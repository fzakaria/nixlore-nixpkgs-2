From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autosuspend: init at 4.0.0
Date: Tue, 05 Oct 2021 06:15:00 +0000
Message-ID: <140532.rc721918401@nixpkgs.nixlore.dev>
In-Reply-To: <140532.patch.9e7be48e4018@nixpkgs.nixlore.dev>
References: <140532@nixpkgs.nixlore.dev> <140532.patch.9e7be48e4018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140532#discussion_r721918401
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/autosuspend/default.nix b/pkgs/os-specific/linux/autosuspend/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    "test_smoke"
> +    "test_multiple_sessions"
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with lib ; {
> +    description = "Periodically suspends a system on inactivity and wakes it up again automatically in case it is needed";

```suggestion
    description = "A daemon to automatically suspend and wake up a system";
```

Smaller description, taken from the website.
Usually those descriptions are displayed by `nix-env --query`; keeping them short (below the 80-char limit) helps when displayed in terminals.
