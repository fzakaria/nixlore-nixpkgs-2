From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinycc: fix for darwin
Date: Wed, 20 Jul 2022 23:05:42 +0000
Message-ID: <181990.c1190853519@nixpkgs.nixlore.dev>
In-Reply-To: <181990@nixpkgs.nixlore.dev>
References: <181990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181990#issuecomment-1190853519
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to fail on aarch64-darwin:
```ShellSession
$ nix log /nix/store/c37pgc1jnpfkpcpalpslay356gajbp5m-tcc-0.9.27+date=2022-01-11.drv | ix
http://ix.io/44YZ
```
