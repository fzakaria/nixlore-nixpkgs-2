From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lock-handler: init with corresponding package at 2.4.2
Date: Sat, 02 Dec 2023 18:33:52 +0000
Message-ID: <259196.rc1412851032@nixpkgs.nixlore.dev>
In-Reply-To: <259196.patch.e103c5cfcf63@nixpkgs.nixlore.dev>
References: <259196@nixpkgs.nixlore.dev> <259196.patch.e103c5cfcf63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259196#discussion_r1412851032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-lock-handler/package.nix b/pkgs/by-name/sy/systemd-lock-handler/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromSourcehut {
> +    owner = "~whynothugo";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-sTVAabwWtyvHuDp/+8FKNbfej1x/egoa9z1jLIMJuBg=";
> +  };
> +
> +  vendorSha256 = "sha256-dWzojV3tDA5lLdpAQNC9NaADGyvV7dNOS3x8mfgNNtA=";

```suggestion
  vendorHash = "sha256-dWzojV3tDA5lLdpAQNC9NaADGyvV7dNOS3x8mfgNNtA=";
```
