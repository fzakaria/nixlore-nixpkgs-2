From: "Soliprem" <Soliprem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim uv_dlopen cannot open libstdc++
Date: Tue, 28 Feb 2023 08:31:23 +0000
Message-ID: <207003.c1447770416@nixpkgs.nixlore.dev>
In-Reply-To: <207003@nixpkgs.nixlore.dev>
References: <207003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207003#issuecomment-1447770416
X-GitHub-Login: Soliprem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It happened to me twice. Simply uninstalling all the parsers and installing them back fixes it for me
(once in neovim)
```TSUninstall all```
Then my config reinstalls them and everything's fine
