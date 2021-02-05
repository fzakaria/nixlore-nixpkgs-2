From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #98209. Test all agda packages
Date: Fri, 05 Feb 2021 11:08:29 +0000
Message-ID: <98214.c773966362@nixpkgs.nixlore.dev>
In-Reply-To: <98214@nixpkgs.nixlore.dev>
References: <98214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98214#issuecomment-773966362
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this,

```
all = withPackages (builtins.filter (x: x ? isAgdaDerivation) (lib.attrValues (removeAttrs self ["all"])));
```
