From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3: add some modules
Date: Tue, 16 May 2023 17:21:04 +0000
Message-ID: <230370.rc1195475903@nixpkgs.nixlore.dev>
In-Reply-To: <230370.rc1194918050@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev> <230370.rc1194918050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370#discussion_r1195475903
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/auto-gpt-plugin-template/default.nix b/pkgs/development/python-modules/auto-gpt-plugin-template/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    inherit version;
> +    pname = "auto_gpt_plugin_template";
> +    hash = "sha256-P1ERD3jbSQqJpRQvzfRBdu8IgSWkGPUHsQDoE+pa/QY=";
> +  };
> +
> +  nativeBuildInputs = [
> +    hatchling
> +    abstract-singleton

I think I fixed everything, could you please have another quick look?
