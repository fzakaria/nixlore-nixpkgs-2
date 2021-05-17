From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add missing [DHCPServer] options
Date: Mon, 17 May 2021 16:30:01 +0000
Message-ID: <123385.rc633682652@nixpkgs.nixlore.dev>
In-Reply-To: <123385.patch.faeb9e3233e1@nixpkgs.nixlore.dev>
References: <123385@nixpkgs.nixlore.dev> <123385.patch.faeb9e3233e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123385#discussion_r633682652
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -716,10 +716,17 @@ let
> [...]
>            "EmitSIP"
>            "SIP"
> +          "EmitPOP3"
> +          "POP3"
> +          "EmitSMTP"
> +          "SMTP"
> +          "EmitLPR"
> +          "LPR="

```suggestion
          "LPR"
```
