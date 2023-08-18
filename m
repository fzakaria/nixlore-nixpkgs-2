From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carbon-now-cli: use buildNpmPackage
Date: Fri, 18 Aug 2023 11:02:39 +0000
Message-ID: <249877.c1683748474@nixpkgs.nixlore.dev>
In-Reply-To: <249877@nixpkgs.nixlore.dev>
References: <249877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249877#issuecomment-1683748474
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's weird that it built without this error for me but now I also get the same error:
```
> if [ -d 'dist' ]; then trash dist; fi && tsc && trash dist/coverage && trash dist/test

Error: EACCES: permission denied, mkdir '/.Trash-1000'
```
