From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sat, 28 Jan 2023 12:38:00 +0000
Message-ID: <209192.rc1089726872@nixpkgs.nixlore.dev>
In-Reply-To: <209192.patch.f772d2e69b45@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.patch.f772d2e69b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1089726872
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/default.nix b/pkgs/servers/monitoring/cockpit/default.nix
> @@ -0,0 +1,223 @@
> [...]
> +    autoreconfHook
> +    makeWrapper
> +    docbook_xml_dtd_43
> +    docbook_xsl
> +    findutils
> +    gettext
> +    git
> +    libxslt.bin

```suggestion
    (lib.getBin libxslt)
```
