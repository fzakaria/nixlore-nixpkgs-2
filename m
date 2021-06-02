From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt-wizard: init at 3.2.1
Date: Wed, 02 Jun 2021 10:32:04 +0000
Message-ID: <125355.rc643831443@nixpkgs.nixlore.dev>
In-Reply-To: <125355.patch.2e4df1d5c4c6@nixpkgs.nixlore.dev>
References: <125355@nixpkgs.nixlore.dev> <125355.patch.2e4df1d5c4c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125355#discussion_r643831443
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mutt-wizard/default.nix b/pkgs/tools/misc/mutt-wizard/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "System for automatically configuring mutt and isync";
> +    homepage = "https://github.com/LukeSmithxyz/mutt-wizard";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ shamilton ];
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.unix;
```
It works on darwin as well.
