From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashlink: init at 1.12
Date: Sat, 25 Jun 2022 18:37:23 +0000
Message-ID: <179019.rc906712362@nixpkgs.nixlore.dev>
In-Reply-To: <179019.patch.58f73da66884@nixpkgs.nixlore.dev>
References: <179019@nixpkgs.nixlore.dev> <179019.patch.58f73da66884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179019#discussion_r906712362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/hashlink/default.nix b/pkgs/development/interpreters/hashlink/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    description = "A virtual machine for Haxe";
> +    homepage = "https://hashlink.haxe.org/";
> +    license = licenses.mit;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ iblech locallycompact ];
> +  };
> +
> +  patches = [ ./hashlink.patch ];

```suggestion
```
