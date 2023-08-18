From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mommy: init at 1.2.3
Date: Fri, 18 Aug 2023 21:44:34 +0000
Message-ID: <250034.rc1298885143@nixpkgs.nixlore.dev>
In-Reply-To: <250034.patch.c66b43deecbb@nixpkgs.nixlore.dev>
References: <250034@nixpkgs.nixlore.dev> <250034.patch.c66b43deecbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250034#discussion_r1298885143
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mommy/default.nix b/pkgs/tools/misc/mommy/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  meta = with lib; {
> +    description = "mommy's here to support you, in any shell, on any system~ ❤️";
> +    homepage = "https://github.com/FWDekker/mommy";
> +    changelog = "https://github.com/FWDekker/mommy/blob/v${version}/CHANGELOG.md";
> +    license = licenses.unlicense;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ ckie ];
> +  };

```suggestion
    maintainers = with maintainers; [ ckie ];
    mainProgram = "mommy";
  };
```
