From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-import-id: 5.8 -> 5.11
Date: Fri, 26 Feb 2021 02:27:38 +0000
Message-ID: <114427.c786366315@nixpkgs.nixlore.dev>
In-Reply-To: <114427@nixpkgs.nixlore.dev>
References: <114427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114427#issuecomment-786366315
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114427` at c9f1c147 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ssh-import-id <https://gist.github.com/aa5ada95627ddb2bd3bf6bd4c9166f05>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/admin/ssh-import-id/default.nix:34:5:
```
   |
34 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 114427` at c9f1c147 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ssh-import-id <https://gist.github.com/0f615fcce2491c425500165bfc9f95fe>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/admin/ssh-import-id/default.nix:34:5:
```
   |
34 |     license = licenses.gpl3;
   |     ^
```
