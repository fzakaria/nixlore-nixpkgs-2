From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lndinit: init at 0.1.5-beta
Date: Fri, 06 Oct 2023 15:37:00 +0000
Message-ID: <259404.rc1348886816@nixpkgs.nixlore.dev>
In-Reply-To: <259404.patch.aa934c226b1f@nixpkgs.nixlore.dev>
References: <259404@nixpkgs.nixlore.dev> <259404.patch.aa934c226b1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259404#discussion_r1348886816
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lndinit/default.nix b/pkgs/applications/blockchains/lndinit/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lightninglabs";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-7ibjDIDKP1ASvCWiF03aLCR6RXqLxmdkR5UZoU3dneA=";
> +  };
> +
> +  vendorSha256 = "sha256-2AHU5/XSDJAEvAg7LmGxCmrJ/oS84fNF3mXigKFDsb4=";

(non-blocking)
```suggestion
  vendorHash = "sha256-2AHU5/XSDJAEvAg7LmGxCmrJ/oS84fNF3mXigKFDsb4=";
```
