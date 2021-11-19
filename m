From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ares: init at 126
Date: Fri, 19 Nov 2021 21:58:54 +0000
Message-ID: <146443.rc753557276@nixpkgs.nixlore.dev>
In-Reply-To: <146443.patch.b83dac8bd165@nixpkgs.nixlore.dev>
References: <146443@nixpkgs.nixlore.dev> <146443.patch.b83dac8bd165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146443#discussion_r753557276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ares/default.nix b/pkgs/misc/emulators/ares/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  version = "125.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ares-emulator";
> +    repo = "ares";
> +    rev = "v${version}";
> +    sha256 = "1bs5iklpwlkyxh6gb5r2zp9d322dl06gfjmfvxy0xflhpbmlmy0s";
> +    fetchSubmodules = true;

repo has no submodules https://github.com/ares-emulator/ares
