From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.awk-language-server: init at 0.9.4
Date: Mon, 24 Apr 2023 06:20:56 +0000
Message-ID: <206058.c1519453389@nixpkgs.nixlore.dev>
In-Reply-To: <206058@nixpkgs.nixlore.dev>
References: <206058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206058#issuecomment-1519453389
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium Thanks for the hint, I gave it a quick try but ran into various Nix packaging issues. I managed to build it locally though using the following sequence of commands:

```bash
npm install
tsc
node2nix
nix-build 
```
This is good enough for now since I don't need awk very often, but if someone wants to add this to a derivation please share your results :)
