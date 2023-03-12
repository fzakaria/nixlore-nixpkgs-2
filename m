From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcitx: remove version 4
Date: Sun, 12 Mar 2023 12:34:48 +0000
Message-ID: <220776.r1336016448@nixpkgs.nixlore.dev>
In-Reply-To: <220776@nixpkgs.nixlore.dev>
References: <220776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220776#pullrequestreview-1336016448
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested mlterm with 

```Nix
  i18n.inputMethod = {
    enabled = "fcitx5";
    fcitx5.addons = with pkgs; [ fcitx5-mozc ];
  };
```

and `XMODIFIERS=@im=fcitx mlterm` and it works as expected.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
