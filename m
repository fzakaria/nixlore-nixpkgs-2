From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosign: 0.2.0 -> 0.3.0
Date: Tue, 20 Apr 2021 17:13:52 +0000
Message-ID: <119928.rc616884742@nixpkgs.nixlore.dev>
In-Reply-To: <119928.rc616854520@nixpkgs.nixlore.dev>
References: <119928@nixpkgs.nixlore.dev> <119928.rc616854520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119928#discussion_r616884742
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cosign/default.nix b/pkgs/tools/security/cosign/default.nix
> @@ -21,5 +27,6 @@ buildGoModule rec {
>      description = "Container Signing CLI with support for ephemeral keys and Sigstore signing";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ lesuisse ];
> +    platforms = platforms.darwin ++ platforms.linux;

Thanks for the info :+1:
