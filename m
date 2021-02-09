From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail: 3.17.7 -> 3.17.8
Date: Tue, 09 Feb 2021 23:31:57 +0000
Message-ID: <112596.c776316161@nixpkgs.nixlore.dev>
In-Reply-To: <112596@nixpkgs.nixlore.dev>
References: <112596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112596#issuecomment-776316161
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112596` at 53a48160 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- claws-mail <https://gist.github.com/a89fe0857a40f587f7861bd28249aa20>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/mailreaders/claws-mail/default.nix:44:5:
```
   |
44 |     ./mime.patch
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/mailreaders/claws-mail/default.nix:113:5:
```
    |
113 |     license = licenses.gpl3;
    |     ^
```
