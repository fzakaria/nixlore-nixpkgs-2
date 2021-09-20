From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jackline: init
Date: Mon, 20 Sep 2021 08:43:02 +0000
Message-ID: <138576.rc711976947@nixpkgs.nixlore.dev>
In-Reply-To: <138576.rc711867396@nixpkgs.nixlore.dev>
References: <138576@nixpkgs.nixlore.dev> <138576.rc711867396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138576#discussion_r711976947
X-GitHub-Login: oxzi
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

Your suggested change would result in a description of "Whether to enable Whether to enable jackline, a minimalistic secure XMPP client in OCaml. […] </literal>.."

https://github.com/NixOS/nixpkgs/blob/a26de40d124cbe084aef15e92746bd26ef7b4e51/lib/options.nix#L93-L100

I have chosen not to use `mkEnableOption`, as it is imho not really usable for multi-line descriptions.
