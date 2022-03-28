From: "w4" <w4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bin-paste: init at 2.0.0
Date: Mon, 28 Mar 2022 13:29:02 +0000
Message-ID: <165488.c1080652681@nixpkgs.nixlore.dev>
In-Reply-To: <165488@nixpkgs.nixlore.dev>
References: <165488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165488#issuecomment-1080652681
X-GitHub-Login: w4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point, @lovesegfault - thanks for spotting that!

Thanks for the review @SuperSandro2000, I've applied your suggestions in [6eb3f99..f6639c0](https://github.com/NixOS/nixpkgs/compare/6eb3f9965671a7e54155f461bf406ae7f73cc493..f6639c0fb7af22b053aac9bb2e569d53a1e69197).

I've renamed the top-level package in nixpkgs to bin-paste, I've left the NixOS service as `services.bin` though, please let me know if that's alright.

Thanks again

Edit: I've had to revert [the change from `darwin.apple_sdk.frameworks.Security` to `Security`](https://github.com/NixOS/nixpkgs/pull/165488#discussion_r835904230) as it resulted in errors
