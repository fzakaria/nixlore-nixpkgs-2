From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxquota: 4.05 -> 4.06
Date: Tue, 09 Mar 2021 09:05:35 +0000
Message-ID: <115489.c793586084@nixpkgs.nixlore.dev>
In-Reply-To: <115489@nixpkgs.nixlore.dev>
References: <115489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115489#issuecomment-793586084
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115489` at 9282a96e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- quota <https://gist.github.com/05318fb9368aa621df1d0c20cb54ded5> (linuxquota)
- unixtools.quota
- xfstests <https://gist.github.com/d04db6d35be9dc0de2a6f8b41bc87d4b>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/linuxquota/default.nix:20:5:
```
   |
20 |     license = licenses.gpl2; # With some files being BSD as an exception
   |     ^
```
