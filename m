From: "tgharib" <tgharib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bukut: init at 0.11
Date: Thu, 20 Jan 2022 05:46:30 +0000
Message-ID: <155783.rc788367504@nixpkgs.nixlore.dev>
In-Reply-To: <155783.rc788345924@nixpkgs.nixlore.dev>
References: <155783@nixpkgs.nixlore.dev> <155783.rc788345924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155783#discussion_r788367504
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bukut/default.nix b/pkgs/applications/misc/bukut/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +with python3.pkgs; buildPythonApplication rec {
> +  version = "0.11";
> +  pname = "bukut";
> +
> +  src = fetchFromGitHub {
> +    owner = "peterjschroeder";
> +    repo = "bukut";
> +    rev = "9d735490dae9f657a74f33f2eb68656b31a5c5d8";

It's a small github project without any tags
