From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mus: init at 0.1.0
Date: Sun, 20 Aug 2023 16:18:39 +0000
Message-ID: <250375.rc1299401974@nixpkgs.nixlore.dev>
In-Reply-To: <250375.patch.7ecf8a23e3e3@nixpkgs.nixlore.dev>
References: <250375@nixpkgs.nixlore.dev> <250375.patch.7ecf8a23e3e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250375#discussion_r1299401974
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mus/default.nix b/pkgs/applications/audio/mus/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    };
> +  };
> +
> +  meta = with lib; {
> +    description = "a pretty good mpd client";
> +    homepage = "https://sr.ht/~sfr/mus";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ sfr ];

```suggestion
    maintainers = with maintainers; [ sfr ];
    mainProgram = "mus";
```
