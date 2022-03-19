From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] alejandra: init at 0.5.0, add vscode extension
Date: Sat, 19 Mar 2022 12:34:48 +0000
Message-ID: <161804.c1073002269@nixpkgs.nixlore.dev>
In-Reply-To: <161804@nixpkgs.nixlore.dev>
References: <161804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161804#issuecomment-1073002269
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as the Versions in this PR are outdated and mapping in from master works fine.

e.g. using sth. like:
```nix
extensions = with pkgs.vscode-extensions; [
      channels.unstable.vscode-extensions.kamadorueda.alejandra  # available in stable channel from 22.05 onwards
];
```
