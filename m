From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seer: init at 1.7
Date: Sun, 31 Jul 2022 13:40:28 +0000
Message-ID: <181470.rc933989066@nixpkgs.nixlore.dev>
In-Reply-To: <181470.patch.ffe4e6d924a5@nixpkgs.nixlore.dev>
References: <181470@nixpkgs.nixlore.dev> <181470.patch.ffe4e6d924a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181470#discussion_r933989066
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/seer/default.nix b/pkgs/development/tools/misc/seer/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    description = "A Qt gui frontend for GDB";
> +    homepage = "https://github.com/epasveer/seer";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ foolnotion ];
> +  };
> +}
> +

```suggestion
```

Extra newline at end of file (why didn't I see it before?)
