From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd-autopilot: init at 0.2.30
Date: Mon, 28 Mar 2022 00:32:38 +0000
Message-ID: <147388.c1080059034@nixpkgs.nixlore.dev>
In-Reply-To: <147388@nixpkgs.nixlore.dev>
References: <147388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147388#issuecomment-1080059034
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It worked! All checks green! Thanks for the tip @SuperSandro2000 !

- https://github.com/NixOS/nixpkgs/pull/166015/checks 
- https://github.com/NixOS/nixpkgs/pull/166015/checks?check_run_id=5712933241
- https://github.com/NixOS/nixpkgs/pull/166015/checks?check_run_id=5712916405
- https://github.com/NixOS/nixpkgs/pull/166015/checks?check_run_id=5712955567
- https://github.com/NixOS/nixpkgs/pull/166015/checks?check_run_id=5712917294
- https://logs.nix.ci/?key=nixos/nixpkgs.166015&attempt_id=0f2a53b7-f1ad-4f3c-9ee1-15d98f5fb642
- https://logs.nix.ci/?key=nixos/nixpkgs.166015&attempt_id=be23d6c0-8934-4b84-9330-c904c332d8cc
- https://logs.nix.ci/?key=nixos/nixpkgs.166015&attempt_id=e5449d1a-5bc5-4f70-ab5d-c05fa5fd4149
- https://logs.nix.ci/?key=nixos/nixpkgs.166015&attempt_id=3cd2c1e5-797a-41f7-a39e-2512b37f48d2

@sagikazarmark could you please check and add this snipets?

```
vendorSha256 = "sha256-v8UMSObE6w+ULzueEK0UFeebLqoamy/788SQLBmJZ8U=";

proxyVendor = true;
```

Full expression in https://github.com/NixOS/nixpkgs/pull/166015/commits/187cbbf80eafae139a6c5d8ce056943acd73b893
