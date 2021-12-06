From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datefmt: init at 0.2.1
Date: Mon, 06 Dec 2021 15:18:02 +0000
Message-ID: <148822.rc763102977@nixpkgs.nixlore.dev>
In-Reply-To: <148822.rc763051816@nixpkgs.nixlore.dev>
References: <148822@nixpkgs.nixlore.dev> <148822.rc763051816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148822#discussion_r763102977
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/datefmt/default.nix b/pkgs/tools/misc/datefmt/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = {
> +    homepage = "https://jb55.com/datefmt";
> +    description = "A tool that formats timestamps in text streams";
> +    platforms = lib.platforms.all;
> +    license = lib.licenses.gpl3;
> +    maintainers = [ lib.maintainers.jb55 ];

```suggestion
    maintainers = with maintainers; [ jb55 ];
```
