From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deemix: init at 2.0.16
Date: Sun, 10 Jan 2021 13:07:01 +0000
Message-ID: <108942.rc554565145@nixpkgs.nixlore.dev>
In-Reply-To: <108942.patch.dc06b573bddc@nixpkgs.nixlore.dev>
References: <108942@nixpkgs.nixlore.dev> <108942.patch.dc06b573bddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108942#discussion_r554565145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deemix/default.nix b/pkgs/development/python-modules/deemix/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  doCheck = false; # tcp: protocol not found
> +
> +  meta = with lib; {
> +    description = "deezer downloader built from the ashes of Deezloader Remix";
> +    homepage = "https://git.rip/RemixDev/deemix";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ luc65r ];
> +    platforms = platforms.all;

```suggestion
```
