From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpvScripts: use stdenvNoCC and misc. cleanup
Date: Tue, 20 Apr 2021 19:16:43 +0000
Message-ID: <119968.c823536434@nixpkgs.nixlore.dev>
In-Reply-To: <119968@nixpkgs.nixlore.dev>
References: <119968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119968#issuecomment-823536434
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119968` at eee5a743 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- mpvScripts.mpvacious
- mpvScripts.sponsorblock
- mpvScripts.thumbnail

--------

Result of `nixpkgs-review pr 119968` at eee5a743 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- mpvScripts.autoload
- mpvScripts.convert
- mpvScripts.mpvacious
- mpvScripts.simple-mpv-webui
- mpvScripts.sponsorblock
- mpvScripts.thumbnail

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/mpv/scripts/convert.nix:13:15:
```
   |
13 |   patches = [ ./convert.patch ];
   |               ^
```
