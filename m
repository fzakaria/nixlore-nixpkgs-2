From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] srain: init at 1.3.0
Date: Mon, 08 Nov 2021 13:59:08 +0000
Message-ID: <145069.rc744749094@nixpkgs.nixlore.dev>
In-Reply-To: <145069.patch.dcb453fde458@nixpkgs.nixlore.dev>
References: <145069@nixpkgs.nixlore.dev> <145069.patch.dcb453fde458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145069#discussion_r744749094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/srain/default.nix b/pkgs/applications/networking/irc/srain/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    libconfig
> +    libsoup
> +    libsecret
> +    openssl
> +  ];
> +
> +  meta = with lib; {
> +    description = "Modern IRC client written in GTK.";

```suggestion
    description = "Modern IRC client written in GTK";
```
