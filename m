From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosign: 0.2.0 -> 0.3.0
Date: Tue, 20 Apr 2021 16:35:11 +0000
Message-ID: <119928.rc616854520@nixpkgs.nixlore.dev>
In-Reply-To: <119928.patch.647960c60bfc@nixpkgs.nixlore.dev>
References: <119928@nixpkgs.nixlore.dev> <119928.patch.647960c60bfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119928#discussion_r616854520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cosign/default.nix b/pkgs/tools/security/cosign/default.nix
> @@ -21,5 +27,6 @@ buildGoModule rec {
>      description = "Container Signing CLI with support for ephemeral keys and Sigstore signing";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ lesuisse ];
> +    platforms = platforms.darwin ++ platforms.linux;

```suggestion
```

set by buildGoModule
