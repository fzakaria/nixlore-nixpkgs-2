From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildMozillaMach: add options to disable signing requirement and to enable addon sideloading
Date: Tue, 07 Nov 2023 23:17:52 +0000
Message-ID: <244591.c1800372935@nixpkgs.nixlore.dev>
In-Reply-To: <244591@nixpkgs.nixlore.dev>
References: <244591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244591#issuecomment-1800372935
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Separated addon sideloading into its own option, which is enabled for only LibreWolf by default, and is now what is checked by the wrapper builder. I also made a small fix to the extension ID check error message.

Would it be possible to have versions of Firefox compiled to allow addon sideloading that are cached, so people don't need to compile Firefox themself?
