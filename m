From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deno: 1.6.3 -> 1.8.0 -> 1.8.1
Date: Tue, 16 Feb 2021 09:50:56 +0000
Message-ID: <110156.c779718377@nixpkgs.nixlore.dev>
In-Reply-To: <110156@nixpkgs.nixlore.dev>
References: <110156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110156#issuecomment-779718377
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're on `v1.7.4` and there's still no aarch64 rusty_v8 builds

There are 3 options
- Try fix the CI for aarch64 linux rusty_v8 so it builds
  - not likely but worth a try :shrug:
- Try build rusty_v8 from source but using our v8 drv (or prebuilt v8)
  - depends how long the build takes, also there are some packages that are starting to want rusty_v8 too and having many versions of rusty_v8 in the cache might suck
- Drop aarch64 linux :disappointed:
