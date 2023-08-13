From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nltkModels: init punkt at 3.8.1
Date: Sun, 13 Aug 2023 00:28:09 +0000
Message-ID: <248675.rc1292568650@nixpkgs.nixlore.dev>
In-Reply-To: <248675.patch.2e5377257a47@nixpkgs.nixlore.dev>
References: <248675@nixpkgs.nixlore.dev> <248675.patch.2e5377257a47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248675#discussion_r1292568650
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/nltk_data/default.nix b/pkgs/tools/text/nltk_data/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +let
> +  base = {
> +    version = "unstable-2023-02-02";
> +    src = fetchFromGitHub {
> +      owner = "nltk";
> +      repo = "nltk_data";
> +      rev = "5db857e6f7df11eabb5e5665836db9ec8df07e28";
> +      sha256 = "sha256-RFywUkesoUL8tbiKLs6Pa+NpoEOq9eu1dP83n5XkNpY=";

```suggestion
      hash = "sha256-RFywUkesoUL8tbiKLs6Pa+NpoEOq9eu1dP83n5XkNpY=";
```
