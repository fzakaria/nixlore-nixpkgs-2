From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] src-cli: init at 4.0.0
Date: Mon, 03 Oct 2022 12:53:48 +0000
Message-ID: <194187.rc985748231@nixpkgs.nixlore.dev>
In-Reply-To: <194187.patch.21c3a4971e40@nixpkgs.nixlore.dev>
References: <194187@nixpkgs.nixlore.dev> <194187.patch.21c3a4971e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194187#discussion_r985748231
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/src-cli/default.nix b/pkgs/development/tools/misc/src-cli/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  subPackages = [ "cmd/src" ];
> +
> +  CGO_ENABLED = 0;
> +
> +  ldflags = [ "-X github.com/sourcegraph/src-cli/internal/version.BuildTag=${version}" ];
> +
> +  meta = with lib; {

Could you add `changelog = "https://github.com/sourcegraph/src-cli/blob/${version}/CHANGELOG.md";`?
