From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maa-assistant-arknights: init at 5.2.0, maa-cli: init at 0.4.4
Date: Sun, 15 Oct 2023 15:22:56 +0000
Message-ID: <254916.rc1359897187@nixpkgs.nixlore.dev>
In-Reply-To: <254916@nixpkgs.nixlore.dev>
References: <254916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254916#discussion_r1359897187
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/MaaX/package.nix b/pkgs/by-name/ma/MaaX/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +in stdenv.mkDerivation rec {
> +
> +  pname = "maax";
> +  version = "2.0.0-beta.14";
> +
> +  src = fetchzip {
> +    url = "https://github.com/MaaAssistantArknights/MaaX/releases/download/v2.0.0-beta.14/maa-x-linux-x64-2.0.0-beta.14.zip";

```suggestion
    url = "https://github.com/MaaAssistantArknights/MaaX/releases/download/${version}/maa-x-linux-x64-${version}.zip";
```
