From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadm: use resholvePackage
Date: Sun, 09 Jan 2022 21:49:02 +0000
Message-ID: <154190.c1008430373@nixpkgs.nixlore.dev>
In-Reply-To: <154190@nixpkgs.nixlore.dev>
References: <154190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154190#issuecomment-1008430373
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two notes for posterity:
1. Up until the release of resholve 0.6.0, "is it sophisticated enough to package yadm?" was my primary measuring stick for progress. That makes this one of the most complicated packages I've ~successfully converted to use `resholve` so far. 

    I've had it packaged since September, but I held off on the PR until now because I'd like this to have a few months to air out in unstable in case it causes any trouble.
2. Because it's an important bellwether for resholve, I also took some time to record a packaging tutorial (video) and write an accompanying blog post walking through the packaging process. The video is embedded in the post: 

    https://www.t-ravis.com/post/nix/advanced_shell_packaging_resholve_yadm/
