From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etesync-dav: 0.20.0 -> 0.30.6
Date: Tue, 01 Dec 2020 17:05:58 +0000
Message-ID: <105519.rc533576625@nixpkgs.nixlore.dev>
In-Reply-To: <105519.rc532997675@nixpkgs.nixlore.dev>
References: <105519@nixpkgs.nixlore.dev> <105519.rc532997675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105519#discussion_r533576625
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
> @@ -2,31 +2,27 @@
> [...]
> -  checkInputs = with python3Packages; [
> -    pytest
> -  ];
> -
> -  checkPhase = ''
> -    pytest
> -  '';
> +  doCheck = false;

0.30.6 doesn't come with any tests and `pythonImportsCheck = [ "etesync-dav" ]` fails. What do you recommend the best solution is in this case?
