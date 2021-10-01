From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Fri, 01 Oct 2021 16:52:49 +0000
Message-ID: <124556.c932391003@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#issuecomment-932391003
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Thanks for the suggestion! I added it to pkgs/top-level/all-packages.nix, and put the command you suggested at the top of the first comment of this PR.

Detecting whether the wrong number of arguments are passed could be tricky - especially if it is not the last element. That said, I added a check to make it not fail silently if the number of arguments to the last argument is wrong.
