From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nfd: init at 0.7.1
Date: Sun, 14 Nov 2021 19:54:32 +0000
Message-ID: <144010.rc748900420@nixpkgs.nixlore.dev>
In-Reply-To: <144010.patch.47087065bcbc@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev> <144010.patch.47087065bcbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010#discussion_r748900420
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    build/unit-tests-tools
> +    runHook postCheck
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "http://named-data.net/";
> +    description = "Named Data Neworking (NDN) Forwarding Daemon";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```

https://github.com/named-data/NFD/blob/master/COPYING.md
