From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: 1.6.1 -> 1.7.0
Date: Sat, 04 Sep 2021 16:23:37 +0000
Message-ID: <136505.c913000164@nixpkgs.nixlore.dev>
In-Reply-To: <136505@nixpkgs.nixlore.dev>
References: <136505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136505#issuecomment-913000164
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why it was tested, but `nixos-install-tools` doesn't seem to depend on `rofi`:

```
→ nix-store --query $(nix-instantiate -A nixos-install-tools) --requisites --include-outputs|grep rofi; echo $?
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
1
```
