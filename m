From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq_8_14: init at 8.14+rc1
Date: Fri, 17 Sep 2021 13:54:52 +0000
Message-ID: <138274.rc711077552@nixpkgs.nixlore.dev>
In-Reply-To: <138274.patch.baa7d5b8cec3@nixpkgs.nixlore.dev>
References: <138274@nixpkgs.nixlore.dev> <138274.patch.baa7d5b8cec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138274#discussion_r711077552
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/bignums/default.nix b/pkgs/development/coq-modules/bignums/default.nix
> @@ -8,6 +8,7 @@ with lib; mkCoqDerivation {
>    defaultVersion = if versions.isGe "8.5" coq.coq-version
>      then "${coq.coq-version}.0" else null;
>  
> +  release."8.14.0".sha256 = "sha256:0jsgdvj0ddhkls32krprp34r64y1rb5mwxl34fgaxk2k4664yq06";

Is the `sha:` prefix intended?
