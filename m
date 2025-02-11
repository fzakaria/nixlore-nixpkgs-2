From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readexe: init at 0.1.3
Date: Tue, 11 Feb 2025 13:53:39 +0000
Message-ID: <247799.rc1950896354@nixpkgs.nixlore.dev>
In-Reply-To: <247799.patch.1e68e18065db@nixpkgs.nixlore.dev>
References: <247799@nixpkgs.nixlore.dev> <247799.patch.1e68e18065db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247799#discussion_r1950896354
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readexe/package.nix b/pkgs/by-name/re/readexe/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    description = "Reads out structural information on Microsoft .exe formats";
> +    homepage = "https://github.com/segin/readexe";
> +    license = with licenses; [
> +      isc
> +      bsd3
> +    ];
> +    maintainers = with maintainers; [ evils ];
> +  };

```suggestion
    mainProgram = "readexe";
  };
```
