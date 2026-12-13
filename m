From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rublk: init at 0.2.19
Date: Sun, 13 Dec 2026 08:55:44 +0000
Message-ID: <601706.rc4903237110@nixpkgs.nixlore.dev>
In-Reply-To: <601706.patch.d9b083323aa1@nixpkgs.nixlore.dev>
References: <601706@nixpkgs.nixlore.dev> <601706.patch.d9b083323aa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601706#discussion_r4903237110
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213085544.etGjvQqTZr32_KYNKBIhoNe1BT23DlkgdaCFtvdd5e8@z>

> diff --git a/pkgs/by-name/ru/rublk/package.nix b/pkgs/by-name/ru/rublk/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  runtimeDependencies = [ ocl-icd ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

Really nicely packaged, only comment I have is that a changelog link would be good
