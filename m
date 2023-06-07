From: "stackshadow" <stackshadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: Fix missing getconf
Date: Wed, 07 Jun 2023 15:43:57 +0000
Message-ID: <236277.c1581091199@nixpkgs.nixlore.dev>
In-Reply-To: <236277@nixpkgs.nixlore.dev>
References: <236277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236277#issuecomment-1581091199
X-GitHub-Login: stackshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info. I checked out this commit: https://github.com/NixOS/nixpkgs/commit/1a217e97858e1ec4fe2c1e4bda6bb2bae923b983

I use this in my deployment as nixpkgs:

```
builtins.fetchTarball {
  url =
    "https://github.com/NixOS/nixpkgs/archive/1a217e97858e1ec4fe2c1e4bda6bb2bae923b983.tar.gz";
  sha256 = "sha256:0l009zs3pq2iifhf00j39d2vmh553gbn930wi5z869ihm2krx4pa";
}

```
Maybe i did something wrong here 🤔
