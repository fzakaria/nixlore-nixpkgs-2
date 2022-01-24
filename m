From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcap: Init at 2.47.12
Date: Mon, 24 Jan 2022 20:00:56 +0000
Message-ID: <156282.rc791107555@nixpkgs.nixlore.dev>
In-Reply-To: <156282.patch.3283eff27c22@nixpkgs.nixlore.dev>
References: <156282@nixpkgs.nixlore.dev> <156282.patch.3283eff27c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156282#discussion_r791107555
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dcap/default.nix b/pkgs/tools/networking/dcap/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  doCheck = true;
> +
> +  checkInputs = [ cunit ];
> +
> +  outputs = [ "bin" "dev" "out" "man" "doc" ];
> +
> +  meta = with lib; {

Could you add `meta.mainProgram`?
