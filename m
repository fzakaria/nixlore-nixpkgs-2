From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to manually replicate/reproduce/obtain the sha256 hash specified in Nix with fetchgit or fetchFromGitHub?
Date: Sat, 05 Sep 2020 19:29:28 +0000
Message-ID: <191128.c1246030454@nixpkgs.nixlore.dev>
In-Reply-To: <191128@nixpkgs.nixlore.dev>
References: <191128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191128#issuecomment-1246030454
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat., Sep. 5, 2020, 05:36 Paul Young, <notifications@github.com> wrote:

> You can use lib.fakeSha256 and lib.fakeSha512
>
Maybe I'm just being whiney but these aren't very convenient for me.
Notably you need to check if lib is available, if it isn't then you need to
add then remove it. And you need to remember the exact name and
capitalization. It clearly isn't a ton of work, but it is definitely an
inconvenience. Personally I have a macro in my editor which solves the
issue for me but when trying to write tutorials and similar it is not ideal
to say "paste this into your vimrc".
