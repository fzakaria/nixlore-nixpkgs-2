From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlybird: init at 1.25.0
Date: Wed, 21 Apr 2021 00:45:16 +0000
Message-ID: <119994.rc617126226@nixpkgs.nixlore.dev>
In-Reply-To: <119994.patch.9e5f85137b2b@nixpkgs.nixlore.dev>
References: <119994@nixpkgs.nixlore.dev> <119994.patch.9e5f85137b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119994#discussion_r617126226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/earlybird/default.nix b/pkgs/tools/security/earlybird/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "4f365f1c02972dc0a68a196a262912d9c4325b21";
> +    sha256 = "UZXHYBwBmb9J1HrE/htPZcKvZ+7mc+oXnUtzgBmBgN4=";
> +  };
> +
> +  vendorSha256 = "oSHBR1EvK/1+cXqGNCE9tWn6Kd/BwNY3m5XrKCAijhA=";
> +
> +  meta = with lib; {
> +    description = "A sensitive data detection tool capable of scanning source code repositories for clear text password violations, PII, outdated cryptography methods, key files and more";

```suggestion
    description = "A sensitive data detection tool capable of scanning source code repositories for password, key files and more";
```

thats to long. We could move the full text into longDescription.
