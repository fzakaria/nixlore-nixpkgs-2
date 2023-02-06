From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circt: init at 1.29.0
Date: Mon, 06 Feb 2023 05:41:29 +0000
Message-ID: <214870.c1418548336@nixpkgs.nixlore.dev>
In-Reply-To: <214870@nixpkgs.nixlore.dev>
References: <214870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214870#issuecomment-1418548336
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And you may with to schedule it as big-parallel:
```
requiredSystemFeatures = [ "big-parallel" ];
```
