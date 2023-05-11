From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg(zellij): include plugins when building
Date: Thu, 11 May 2023 23:45:54 +0000
Message-ID: <197377.c1544897075@nixpkgs.nixlore.dev>
In-Reply-To: <197377@nixpkgs.nixlore.dev>
References: <197377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197377#issuecomment-1544897075
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@utkarshgupta137 , @colemickens 

I pushed the plugin changes now to: [a-kenji/zellij-nix](https://github.com/a-kenji/zellij-nix)
the default package is building the plugins now from source: `packages.x86_64-linux.default `, you should also be able to patch the default output successfully, or the  individual plugins: `plugins.x86_64-linux.compact-bar`
