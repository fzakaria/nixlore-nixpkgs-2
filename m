From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: android-sdk
Date: Mon, 24 Jul 2023 07:49:13 +0000
Message-ID: <245050.c1647392490@nixpkgs.nixlore.dev>
In-Reply-To: <245050@nixpkgs.nixlore.dev>
References: <245050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245050#issuecomment-1647392490
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
export NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE=1
nix-shell -p androidenv.androidPkgs_9_0.androidsdk --impure
```
