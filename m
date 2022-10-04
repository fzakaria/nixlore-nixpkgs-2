From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] lua: test the interpreter
Date: Tue, 04 Oct 2022 23:25:35 +0000
Message-ID: <177556.rc987408202@nixpkgs.nixlore.dev>
In-Reply-To: <177556.r1130714040@nixpkgs.nixlore.dev>
References: <177556@nixpkgs.nixlore.dev> <177556.r1130714040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177556#discussion_r987408202
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/make-wrapper/lib.nix b/pkgs/test/make-wrapper/lib.nix
> @@ -0,0 +1,15 @@
> +{

Please keep it near your test for this PR. You can follow it up with a proposal to make it available to other code later, which is a different goal from testing lua, and needs different reviewers. By splitting the work, your PR will be easier to merge.
