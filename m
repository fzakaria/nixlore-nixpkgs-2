From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rotp: init at 1.04
Date: Mon, 24 Jul 2023 22:32:13 +0000
Message-ID: <213867.rc1272823453@nixpkgs.nixlore.dev>
In-Reply-To: <213867@nixpkgs.nixlore.dev>
References: <213867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213867#discussion_r1272823453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -246,6 +246,12 @@ in mkLicense lset) ({
>      free = false;
>    };
>  
> +  cc-by-nc-nd-40 = {
> +    spdxId = "CC-BY-NC-ND-4.0";
> +    fullName = "Creative Commons Attribution Non Commercial No Derivatives 4.0 International";
> +    free = false;
> +  };

This got added in the meantime, so to fix eval it needs to be dropped again
