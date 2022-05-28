From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 22.05
Date: Sat, 28 May 2022 01:12:36 +0000
Message-ID: <172160.c1140127584@nixpkgs.nixlore.dev>
In-Reply-To: <172160@nixpkgs.nixlore.dev>
References: <172160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172160#issuecomment-1140127584
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've kinda put down a list of packages broken with stdenv update #zhfff
https://gist.github.com/cab404/96259f25450d778e744108c0ea9bfaa8
it’s parsed from hydra outputs with smth like that
```js
[ ...(document.querySelector("#tabs-now-fail > table:nth-child(1) > tbody:nth-child(2)").children) ]
.filter((e) => e.getElementsByClassName("build-status")[0].attributes["alt"].value === "Failed" )
.filter((e) => e.children[5].textContent === "x86_64-linux")
.map((r) => r.children[2].textContent)
```

these only include ones broken in [this eval (1756238)](https://hydra.nixos.org/eval/1756238) and still broken in [this (1763443)](https://hydra.nixos.org/eval/1763443)
