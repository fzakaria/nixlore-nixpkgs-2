From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] traefik: add patch for CVE-2021-27375
Date: Thu, 25 Mar 2021 19:27:18 +0000
Message-ID: <117536.c807332365@nixpkgs.nixlore.dev>
In-Reply-To: <117536@nixpkgs.nixlore.dev>
References: <117536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117536#issuecomment-807332365
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because ...why? Without specific evidence of flaws, the assumption that a newer version is inherently more secure doesn't hold water. New versions fix issues, but also introduce them. Just today OpenSSL dropped their vulnerability which was only introduced in October.

I also hardly think it's realistic calling 6 month old software "ancient". This may mark me as old fashioned but I still consider Debian's approach to be pretty much the gold standard for dependability, and they are still backporting fixes to apache httpd 2.4.38 as their stable offering. And half the world is running on it without significant issue.

Really, I think we should do our best to respect the user's decision to run a branch that we call "stable" and allow those  users that are of the opinion that newer = automatically better run from master.
