From: "Taneb" <Taneb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metamath: 0.193 -> 0.194
Date: Mon, 28 Dec 2020 17:41:03 +0000
Message-ID: <107785.rc549428437@nixpkgs.nixlore.dev>
In-Reply-To: <107785.rc549383488@nixpkgs.nixlore.dev>
References: <107785@nixpkgs.nixlore.dev> <107785.rc549383488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107785#discussion_r549428437
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/metamath/default.nix b/pkgs/development/interpreters/metamath/default.nix
> @@ -2,15 +2,15 @@
> [...]
>    buildInputs = [ autoreconfHook ];
>  
>    src = fetchFromGitHub {
>      owner = "metamath";
>      repo = "metamath-exe";
> -    rev = "f973c81222ebe36580a24f0fa7bbb600990af7d6";
> -    sha256 = "1s9hyknfvhj86g3giayyf3dxzg23iij0rs7bdvj075v9qbyhqn9b";
> +    rev = "01ff8f0d7a4b4e90c9885f9021fe8a944771cee6";

Aaah! They must have started doing that recently, I've checked in the past and not found this.
