From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musescore 4.1.0 segfault on launch
Date: Thu, 20 Jul 2023 08:48:36 +0000
Message-ID: <244409.c1643529307@nixpkgs.nixlore.dev>
In-Reply-To: <244409@nixpkgs.nixlore.dev>
References: <244409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244409#issuecomment-1643529307
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce. Sometimes with these Qt programs, you have to delete your `~/.config/MuseScore` or delete your `~/.cache/MusesScore` directories, because some of your previous settings are not compatible with the new version, and upstream has unfortunately failed to program MuseScore to detect those incompatibilities correctly and handle them gracefully.
