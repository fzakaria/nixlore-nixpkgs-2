From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCad: Create App Bundle with CMake fails on macOS CoreFoundation RPATH @rpath
Date: Sat, 19 Sep 2020 14:28:35 +0000
Message-ID: <98203.c695220056@nixpkgs.nixlore.dev>
In-Reply-To: <98203@nixpkgs.nixlore.dev>
References: <98203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98203#issuecomment-695220056
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume I fix this by putting `CoreFoundation` as in `buildInputs`, right?
Easy enough for `fontconfig`, but what about `gettext` and `curl`? Those are the offending libs I see right now.
