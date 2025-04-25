From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: init at 0.24.6
Date: Fri, 25 Apr 2025 09:16:25 +0000
Message-ID: <195231.rc2059873894@nixpkgs.nixlore.dev>
In-Reply-To: <195231.rc2059869765@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev> <195231.rc2059869765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231#discussion_r2059873894
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    ];
> +  };
> +
> +  meta = with lib; {
> +    description = "Desktop App of the Vikunja to-do list app";
> +    homepage = "https://vikunja.io/";
> +    license = licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ kolaente ];

```suggestion
    maintainers = with lib.maintainers; [ kolaente ];
    mainProgram = "vikunja-desktop";
```
