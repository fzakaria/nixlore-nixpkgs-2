From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphviz: 5.0.0 -> 5.0.1
Date: Fri, 09 Sep 2022 08:59:37 +0000
Message-ID: <188175.c1241701346@nixpkgs.nixlore.dev>
In-Reply-To: <188175@nixpkgs.nixlore.dev>
References: <188175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188175#issuecomment-1241701346
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The variant `graphviz-nox` regressed, too: https://hydra.nixos.org/build/189809471

It's quite possible that we don't configure it as intended, as it says
```
options:
  [...]
  x:             Yes
```
though that part is not a regression.
