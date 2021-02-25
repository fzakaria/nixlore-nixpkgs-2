From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-mini-greeter: 0.4.0 -> 0.5.0
Date: Thu, 25 Feb 2021 12:43:12 +0000
Message-ID: <114353.c785867955@nixpkgs.nixlore.dev>
In-Reply-To: <114353@nixpkgs.nixlore.dev>
References: <114353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114353#issuecomment-785867955
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114353` at 5fba7c1f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- lightdm-mini-greeter <https://gist.github.com/acf37ccac060af259aa9178814ec4cc8>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/display-managers/lightdm-mini-greeter/default.nix:33:5:
```
   |
33 |     license = licenses.gpl3;
   |     ^
```
