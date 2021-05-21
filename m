From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cocotb: 1.5.1 -> 1.5.2
Date: Fri, 21 May 2021 20:58:23 +0000
Message-ID: <116168.c846256255@nixpkgs.nixlore.dev>
In-Reply-To: <116168@nixpkgs.nixlore.dev>
References: <116168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116168#issuecomment-846256255
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sigh.

```
ModuleNotFoundError: No module named 'cocotb_bus'
```

At least one of the `cocotb` tests expects `cocotb-bus`. Could either disable the test or do something super-weird to bootstrap the build of `cocotb-bus` with a `cocotb-bus`-less build of `cocotb` and _then_ use that to build the final user-facing `cocotb`. I'm not sure how much people would approve of that though.
