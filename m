From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPlugins.pdfreader: 1.0.2 -> 2.0.2
Date: Wed, 24 Feb 2021 21:19:49 +0000
Message-ID: <114274.c785391681@nixpkgs.nixlore.dev>
In-Reply-To: <114274@nixpkgs.nixlore.dev>
References: <114274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114274#issuecomment-785391681
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114274` at 9d9829b5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kodiPlugins.pdfreader <https://gist.github.com/eee9576a63917d5f01b08e7256b263b4>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/kodi/plugins.nix:469:17:
```
    |
469 |     patches = [ ./yatp/dont-monkey.patch ];
    |                 ^
```
