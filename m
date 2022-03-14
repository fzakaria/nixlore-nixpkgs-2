From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Separate static libraries to dev outputs automatically
Date: Mon, 14 Mar 2022 17:39:27 +0000
Message-ID: <164141.c1067105285@nixpkgs.nixlore.dev>
In-Reply-To: <164141@nixpkgs.nixlore.dev>
References: <164141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164141#issuecomment-1067105285
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summing up all static libraries on my system, it seems they consume 523M
```
nix-store -qR /run/current-system | xargs -i find {} -name '*.a' | xargs du -ch | tail -1
523M    total
```
