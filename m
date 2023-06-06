From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcc: init at 2.3.168
Date: Tue, 06 Jun 2023 09:27:18 +0000
Message-ID: <141712.rc1219274360@nixpkgs.nixlore.dev>
In-Reply-To: <141712.patch.28373e873e69@nixpkgs.nixlore.dev>
References: <141712@nixpkgs.nixlore.dev> <141712.patch.28373e873e69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141712#discussion_r1219274360
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dcc/default.nix b/pkgs/servers/mail/dcc/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  installFlags = [
> +    "DESTDIR=${placeholder "out"}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Distributed Checksum Clearinghouses";

The Distributed Checksum Clearinghouses or DCC is an anti-spam content filter that runs on a variety of [operating systems](https://www.dcc-servers.net/dcc/INSTALL.html#Compatibility).
```suggestion
    description = "The Distributed Checksum Clearinghouses or DCC is an anti-spam content filter";
```
