From: "dukeofcool199" <dukeofcool199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `prefetch-npm-deps` and `npmBuildPackage` fail to resolve npm dependencies
Date: Wed, 11 Oct 2023 14:46:39 +0000
Message-ID: <260331.c1757851396@nixpkgs.nixlore.dev>
In-Reply-To: <260331@nixpkgs.nixlore.dev>
References: <260331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260331#issuecomment-1757851396
X-GitHub-Login: dukeofcool199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight 

I just ran another test by connecting my PC to my phone hotspot and now `prefetch-npm-deps` works as expected.  So i am now convinced that it has something to do with my internet connection.  Does `prefetch-npm-deps` have any kind of fault tolerance when something goes awry with the internet connection?

I also just tried running `nix build` to build the npm package and am being met with timeout errors

```console
Error: https://registry.npmjs.org/@ampproject/remapping/-/remapping-2.2.1.tgz: Network Error: timed out reading response
       >
       > Caused by:
       >     timed out reading response
```
but I also expect this as I live out in the middle of nowhere and cell service isn't stellar
