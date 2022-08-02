From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdiskmark: init at 2.3.0
Date: Tue, 02 Aug 2022 13:22:30 +0000
Message-ID: <181605.c1202548472@nixpkgs.nixlore.dev>
In-Reply-To: <181605@nixpkgs.nixlore.dev>
References: <181605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181605#issuecomment-1202548472
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checkout this pr (for example with `git pr https://github.com/NixOS/nixpkgs/pull/181605` from `git-extras`) and then
```nix
environment.systemPackages = [
  (let thepr = import /path/to/nixpkgs/clone {}; in thepr.kdiskmark)
];
```
and rebuild
