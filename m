From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ddcci-driver: Module ddcci not found
Date: Thu, 02 Sep 2021 12:24:24 +0000
Message-ID: <136425.c911618841@nixpkgs.nixlore.dev>
In-Reply-To: <136425@nixpkgs.nixlore.dev>
References: <136425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136425#issuecomment-911618841
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kernel module packages should be put in extraModulePackages
```
boot.extraModulePackages = with config.boot.kernelPackages; [ ddcci-driver ];
```
