From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-server: init at 1.4.0
Date: Sat, 22 Oct 2022 12:24:10 +0000
Message-ID: <196937.rc1002456630@nixpkgs.nixlore.dev>
In-Reply-To: <196937.patch.35da064ed574@nixpkgs.nixlore.dev>
References: <196937@nixpkgs.nixlore.dev> <196937.patch.35da064ed574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196937#discussion_r1002456630
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/sonic-server/default.nix b/pkgs/servers/search/sonic-server/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    substitute \
> +      ./examples/config/systemd.service $out/usr/lib/systemd/system/sonic-server.service \
> +      --replace /bin/sonic $out/bin/sonic \
> +      --replace /etc/sonic.cfg $out/etc/sonic/config.cfg
> +  '';
> +
> +  meta = with lib; {
> +    description = "Fast, lightweight and schema-less search backend.";

```suggestion
    description = "Fast, lightweight and schema-less search backend";
```

CONTRIBUTING.md requires descriptions not end in punctuation
