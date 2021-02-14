From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pritunl-ssh: init at 1.0.1674.4
Date: Sun, 14 Feb 2021 23:45:38 +0000
Message-ID: <113112.rc575884168@nixpkgs.nixlore.dev>
In-Reply-To: <113112.rc575823006@nixpkgs.nixlore.dev>
References: <113112@nixpkgs.nixlore.dev> <113112.rc575823006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113112#discussion_r575884168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pritunl-ssh/default.nix b/pkgs/tools/networking/pritunl-ssh/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pritunl";
> +    repo = "pritunl-zero-client";
> +    rev = "1.0.1674.4";
> +    sha256 = "07z60lipbwm0p7s2bxcij21jid8w4nyh6xk2qq5qdm4acq4k1i88";
> +  };
> +
> +  patchPhase = ''

I think you need to add python3 to build inputs.
