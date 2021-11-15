From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellaris: init at 3.1.2.50367
Date: Mon, 15 Nov 2021 12:01:05 +0000
Message-ID: <141610.rc749261077@nixpkgs.nixlore.dev>
In-Reply-To: <141610.patch.3136cd503f2b@nixpkgs.nixlore.dev>
References: <141610@nixpkgs.nixlore.dev> <141610.patch.3136cd503f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141610#discussion_r749261077
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgog/default.nix b/pkgs/build-support/fetchgog/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +  name = filename;
> +  inherit sha256;
> +  url = "https://www.gog.com/downloads/${slug}/en3installer0";
> +  message = ''
> +    Unfortunately, we cannot download ${slug} (${filename}) from GOG
> +    automatically. Please go to ${url} to sign in to GOG and download it
> +    yourself, and add it to the Nix store using
> +      nix-store --add-fixed sha256 ${filename}

```suggestion
    Unfortunately, we cannot download ${slug} (${filename}) from GOG automatically.
    Please go to ${url}, sign into GOG if you are not already and download the file.
    Then add it to the Nix store using
      nix-store --add-fixed sha256 ${filename}
```
