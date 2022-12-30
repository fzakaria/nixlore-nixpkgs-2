From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtbase depends on gdb via valgrind
Date: Fri, 30 Dec 2022 14:06:30 +0000
Message-ID: <208246.c1367937787@nixpkgs.nixlore.dev>
In-Reply-To: <208246@nixpkgs.nixlore.dev>
References: <208246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208246#issuecomment-1367937787
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@milahu The inputs are only propagated in the `dev` output and that's what other packages use.

I only came across this because I found gdb in my system closure. `nix why-depends` showed \<the package\> -> quazip -> qtbase -> valgrind -> gdb

@NickCao why did you add valgrind to qt6's propagatedBuildInputs?
