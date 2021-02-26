From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabridge, yabridgectl: 3.0.0 -> 3.0.1
Date: Fri, 26 Feb 2021 19:33:19 +0000
Message-ID: <114476.rc583871097@nixpkgs.nixlore.dev>
In-Reply-To: <114476.patch.fd96e5ae460d@nixpkgs.nixlore.dev>
References: <114476@nixpkgs.nixlore.dev> <114476.patch.fd96e5ae460d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114476#discussion_r583871097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/yabridge/default.nix b/pkgs/tools/audio/yabridge/default.nix
> @@ -51,19 +51,19 @@ let
>        repo = "vst3sdk";
>        rev = version;
>        fetchSubmodules = true;
> -      sha256 = "1fqpylkbljifwdw2z75agc0yxnhmv4b09fxs3rvlw1qmm5mwx0p2";
> +      sha256 = "sha256-4oLOa6kVB053Hrq7BBbZFdruAXuqnC944y5Kuib1F7s=";

```suggestion
      hash = "sha256-4oLOa6kVB053Hrq7BBbZFdruAXuqnC944y5Kuib1F7s=";
```
