From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jackline: init
Date: Mon, 20 Sep 2021 04:10:48 +0000
Message-ID: <138576.rc711867396@nixpkgs.nixlore.dev>
In-Reply-To: <138576.patch.36ee7490fb9e@nixpkgs.nixlore.dev>
References: <138576@nixpkgs.nixlore.dev> <138576.patch.36ee7490fb9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138576#discussion_r711867396
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jackline.nix b/nixos/modules/services/misc/jackline.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +        By doing so, jackline will be run in a screen session. One can attach
> +        this session via <literal>sudo -u jackline screen -x jackline-screen</literal>.
> +      '';
> +      type = types.bool;
> +      default = false;
> +      example = true;
> +    };

```suggestion
    enable = mkEnableOption ''
        Whether to enable jackline, a minimalistic secure XMPP client in OCaml.
        
        By doing so, jackline will be run in a screen session. One can attach
        this session via <literal>sudo -u jackline screen -x jackline-screen</literal>.
      '';
```
