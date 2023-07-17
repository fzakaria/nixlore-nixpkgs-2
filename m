From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] evcxr.withPackages for Rust package environments
Date: Mon, 17 Jul 2023 08:34:27 +0000
Message-ID: <236407.c1637604963@nixpkgs.nixlore.dev>
In-Reply-To: <236407@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407#issuecomment-1637604963
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And, there has been some recent work on a RFC 92 PR, so these perf issues may not exist forever.

Yep, but we'll also need to wait until the min Nix supported by nixpkgs version is bumped up sufficiently. I'll mark this as a draft now to make it clear that I don't think it's mergeable as-is given the current approach.

However: I don't want to discourage you from working on that! I kinda like this, our disagreement is whether or not it belongs to nixpkgs, so it's perfectly alright to continue working on that here and depending on whether or not we'll throw this into nixpkgs it will either be merged in the long run or put into a flake I'd say.
