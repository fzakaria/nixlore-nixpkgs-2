From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tensorflow: update to 2.3.0
Date: Thu, 10 Sep 2020 12:24:56 +0000
Message-ID: <95824.c690245259@nixpkgs.nixlore.dev>
In-Reply-To: <95824@nixpkgs.nixlore.dev>
References: <95824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95824#issuecomment-690245259
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danieldk You're right, it is in fact able to find some CUDA libraries in my production environment. Unfortunately, this is not the version which corresponds to my kernel.
@matthewbauer Previously, I was able to override the version of CUDA used by tensorflow by overriding `nvidia_x11` in linuxPackages. I was able to make it work by putting the appropriate links in /run/opengl-driver, but I am still getting the error:
```
tensorflow.python.framework.errors_impl.InternalError: cudaGetDevice() failed. Status: CUDA driver version is insufficient for CUDA runtime version
```
Any idea could be helpful here.
