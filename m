From: "borgenk" <borgenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-lldb: libcodelldb.so not found
Date: Sun, 04 Jun 2023 10:13:05 +0000
Message-ID: <234908.c1575502617@nixpkgs.nixlore.dev>
In-Reply-To: <234908@nixpkgs.nixlore.dev>
References: <234908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234908#issuecomment-1575502617
X-GitHub-Login: borgenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From VSCode:

> /nix/store/5yh327ma20pm7541w7vdj79y0ckm9g0n-vscode-extension-vadimcn-vscode-lldb-1.9.1/share/vscode/extensions/vadimcn.vscode-lldb/adapter/libcodelldb.so: cannot open shared object file: No such file or directory

Content in that directory:
```
codelldb
libcodelldb.a
```

Not sure if related to the latest update, but pinging @natsukium in case you know.
