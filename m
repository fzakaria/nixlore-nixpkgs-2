From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.tophat: patch missing dependency
Date: Thu, 05 Jan 2023 17:36:27 +0000
Message-ID: <201318.c1372525022@nixpkgs.nixlore.dev>
In-Reply-To: <201318@nixpkgs.nixlore.dev>
References: <201318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201318#issuecomment-1372525022
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@diegobfernandez There are multiple ways to go about it. IIRC there is some function to apply a patch onto `nixpkgs` itself. But maybe the easiest option is to just take this commit on a local nixpkgs checkout and use that.

Good luck, and I suggest going to the [forum](https://discourse.nixos.org/) for any further questions.
Also, merging this PR is blocked on somebody needing to test it, so make sure to report back your results :)
