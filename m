From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Wed, 18 Aug 2021 14:25:28 +0000
Message-ID: <126990.c901160309@nixpkgs.nixlore.dev>
In-Reply-To: <126990@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#issuecomment-901160309
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sbellem I have the build working, here is how it looks like https://github.com/arcz/nixpkgs/blob/sgx-sdk-wip/pkgs/os-specific/linux/sgx-sdk/default.nix. Can you confirm it's working for you?

```
$ nix-build -A sgx-sdk
$ ll result/sgxsdk/                                                                                                                                                 
total 40K                                                                                                                                                                                               
dr-xr-xr-x  3 artur artur 4.0K Dec 31  1969 bin                                                                                                                                                         
-r--r--r--  1 artur artur 2.8K Dec 31  1969 buildenv.mk
-r--r--r--  1 artur artur  339 Dec 31  1969 environment
dr-xr-xr-x  6 artur artur 4.0K Dec 31  1969 include
dr-xr-xr-x  5 artur artur 4.0K Dec 31  1969 lib64
dr-xr-xr-x  2 artur artur 4.0K Dec 31  1969 licenses
dr-xr-xr-x  2 artur artur 4.0K Dec 31  1969 pkgconfig
dr-xr-xr-x 11 artur artur 4.0K Dec 31  1969 SampleCode
dr-xr-xr-x  2 artur artur 4.0K Dec 31  1969 sdk_libs
-r-xr-xr-x  1 artur artur 1.8K Dec 31  1969 uninstall.sh
```
