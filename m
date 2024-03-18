From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to increate ulimit nofile when using systemd
Date: Mon, 18 Mar 2024 12:15:58 +0000
Message-ID: <159964.c2003758776@nixpkgs.nixlore.dev>
In-Reply-To: <159964@nixpkgs.nixlore.dev>
References: <159964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159964#issuecomment-2003758776
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
security.pam.loginLimits = [
    { domain = "*"; item = "nofile"; type = "-"; value = "32768"; }
    { domain = "*"; item = "memlock"; type = "-"; value = "32768"; }
  ];
```
worked for me too
