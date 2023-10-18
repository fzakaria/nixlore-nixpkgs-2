From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scd2html: init at 1.0.0
Date: Wed, 18 Oct 2023 13:47:37 +0000
Message-ID: <259582.rc1363919710@nixpkgs.nixlore.dev>
In-Reply-To: <259582.patch.7ee3760c985b@nixpkgs.nixlore.dev>
References: <259582@nixpkgs.nixlore.dev> <259582.patch.7ee3760c985b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259582#discussion_r1363919710
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scd2html/package.nix b/pkgs/by-name/sc/scd2html/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "scd2html generates HTML from scdoc source files";
> +    homepage = "https://git.sr.ht/~bitfehler/scd2html";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ianmjones ];
> +    platforms = platforms.unix;
> +  };

```suggestion
    mainProgram = "scd2html";
  };
```
