From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chiaki4deck: init at 1.3.3
Date: Mon, 17 Jul 2023 01:18:55 +0000
Message-ID: <241576.rc1264779947@nixpkgs.nixlore.dev>
In-Reply-To: <241576.rc1264566909@nixpkgs.nixlore.dev>
References: <241576@nixpkgs.nixlore.dev> <241576.rc1264566909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241576#discussion_r1264779947
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/chiaki4deck/default.nix b/pkgs/games/chiaki4deck/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  version = "1.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "streetpea";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-Pb+PuGl9KnYwnpcUJNTn29zpqEtYfPVxmzjRBYDymII=";
> +    fetchSubmodules = true;

Done.
