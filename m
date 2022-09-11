From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsduck: init at 3.31-2761
Date: Sun, 11 Sep 2022 15:04:33 +0000
Message-ID: <190692.rc967843275@nixpkgs.nixlore.dev>
In-Reply-To: <190692.patch.25d00141a812@nixpkgs.nixlore.dev>
References: <190692@nixpkgs.nixlore.dev> <190692.patch.25d00141a812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190692#discussion_r967843275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/tsduck/default.nix b/pkgs/tools/video/tsduck/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "The MPEG Transport Stream Toolkit";
> +    homepage    = "https://github.com/tsduck/tsduck";
> +    license     = licenses.bsd2;
> +    maintainers = with maintainers; [ siriobalmelli ];
> +    platforms   = platforms.all;

```suggestion
    platforms   = platforms.all;
    # requires Xcode
    broken = stdenv.isDarwin;
```
