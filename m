From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rofi-calc is broken (edit: how to install rofi-calc)
Date: Fri, 12 Feb 2021 20:36:32 +0000
Message-ID: <112938.c778441174@nixpkgs.nixlore.dev>
In-Reply-To: <112938@nixpkgs.nixlore.dev>
References: <112938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112938#issuecomment-778441174
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to override the rofi package:
```nix
rofi.override { plugins = [ rofi-calc ]; }
```
