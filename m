From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: 2020-11-09 -> 2020-12-21
Date: Tue, 22 Dec 2020 17:12:27 +0000
Message-ID: <107347.c749666094@nixpkgs.nixlore.dev>
In-Reply-To: <107347@nixpkgs.nixlore.dev>
References: <107347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107347#issuecomment-749666094
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vscode-extensions.matklad.rust-analyzer` failed to build for me.

```
node_rust-analyzer> > tsc && rollup -c
node_rust-analyzer> sh: tsc: command not found
```

Do you forget to update package.json and node-packages simultaneously?
You can reset to master and run `pkgs/development/tools/rust/rust-analyzer/update.sh`, which will update all of them.
