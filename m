From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zeroc-ice-36: 3.6.3 -> 3.6.5, fix; zeroc-ice: 3.7.2 -> 3.7.6, enable tests; both: clarify license
Date: Sat, 21 Aug 2021 16:23:14 +0000
Message-ID: <135087.rc693373678@nixpkgs.nixlore.dev>
In-Reply-To: <135087.patch.39d2d3a288c4@nixpkgs.nixlore.dev>
References: <135087@nixpkgs.nixlore.dev> <135087.patch.39d2d3a288c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135087#discussion_r693373678
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zeroc-ice/uninitialized-variable-warning.patch b/pkgs/development/libraries/zeroc-ice/uninitialized-variable-warning.patch
> @@ -0,0 +1,20 @@
> +diff --git a/test/Glacier2/dynamicFiltering/TestControllerI.h b/test/Glacier2/dynamicFiltering/TestControllerI.h

My suspicion is that a compiler update sets this warning by default now...
