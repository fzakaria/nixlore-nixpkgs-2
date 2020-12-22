From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitit won't install on NixOS 20.09
Date: Tue, 22 Dec 2020 11:33:13 +0000
Message-ID: <107209.c749496239@nixpkgs.nixlore.dev>
In-Reply-To: <107209@nixpkgs.nixlore.dev>
References: <107209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107209#issuecomment-749496239
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mhwombat BTW, it's possible to test building of individual packages without changing the system config, try
```ShellSession
$ nix build -f '<nixpkgs>' gitit
```
