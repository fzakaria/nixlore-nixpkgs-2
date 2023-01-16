From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_"bash:_export:_`RANL=C4=B0B=3Dranlib':_not_a_valid_identifi?= =?utf-8?q?er"_error_on_any_nix-shell_operation?=
Date: Mon, 16 Jan 2023 20:48:09 +0000
Message-ID: <203914.c1384535935@nixpkgs.nixlore.dev>
In-Reply-To: <203914@nixpkgs.nixlore.dev>
References: <203914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203914#issuecomment-1384535935
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ranlib is exported at https://github.com/NixOS/nixpkgs/blob/6796675202b8d32e151a31ec71218cff04b2447a/pkgs/build-support/bintools-wrapper/setup-hook.sh#L57-L65

it's made uppercase with `^^`

```
cmd=ranlib
echo "${cmd^^}"
```

what does the echo output on your system @Dines97
