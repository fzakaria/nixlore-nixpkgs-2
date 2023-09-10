From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] svp: init at 4.5.210-2
Date: Sun, 10 Sep 2023 10:23:25 +0000
Message-ID: <254332.rc1320741149@nixpkgs.nixlore.dev>
In-Reply-To: <254332@nixpkgs.nixlore.dev>
References: <254332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254332#discussion_r1320741149
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/svp-bin/default.nix b/pkgs/applications/video/svp-bin/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "SmoothVideo Project 4 (SVP4)";
> +    homepage = "https://www.svp-team.com/wiki/SVP:Linux";
> +    platforms = [ "x86_64-linux" ];
> +    license = licenses.unfree;
> +    maintainers = [ lib.maintainers.xddxdd ];

```suggestion
    maintainers = with maintainers; [ xddxdd ];
```
