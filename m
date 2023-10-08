From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vesktop / vencord-desktop
Date: Sun, 08 Oct 2023 17:42:12 +0000
Message-ID: <259297.c1752114901@nixpkgs.nixlore.dev>
In-Reply-To: <259297@nixpkgs.nixlore.dev>
References: <259297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259297#issuecomment-1752114901
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How is this different from below?
```nix
(pkgs.discord.override {
  withVencord = true;
})
```
