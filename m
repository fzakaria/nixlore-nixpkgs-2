From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deemix: init at 2.0.16
Date: Sun, 10 Jan 2021 13:06:45 +0000
Message-ID: <108942.rc554565091@nixpkgs.nixlore.dev>
In-Reply-To: <108942.patch.c6b1d8ad0381@nixpkgs.nixlore.dev>
References: <108942@nixpkgs.nixlore.dev> <108942.patch.c6b1d8ad0381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108942#discussion_r554565091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deezer-py/default.nix b/pkgs/development/python-modules/deezer-py/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  doCheck = false; # tcp: protocol not found
> +
> +  meta = with lib; {
> +    description = "A wrapper for all Deezer's APIs";
> +    homepage = "https://git.rip/RemixDev/deezer-py";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ luc65r ];
> +    platforms = platforms.all;

```suggestion
```

set by buildPythonPackage
