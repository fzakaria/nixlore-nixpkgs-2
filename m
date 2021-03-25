From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] traefik: add patch for CVE-2021-27375
Date: Thu, 25 Mar 2021 19:53:09 +0000
Message-ID: <117536.c807372227@nixpkgs.nixlore.dev>
In-Reply-To: <117536@nixpkgs.nixlore.dev>
References: <117536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117536#issuecomment-807372227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Really, I think we should do our best to respect the user's decision to run a branch that we call "stable" and allow those users that are of the opinion that newer = automatically better run from master.

The truth is that we lack lots of important backports which does not make stable more stable.

> This may mark me as old fashioned but I still consider Debian's approach to be pretty much the gold standard for dependability, and they are still backporting fixes to apache httpd 2.4.38 as their stable offering.

This can be a dangerous practice if patches depend on other commits to fully fix a security issue and the patch was not fully validated. 

> Just today OpenSSL dropped their vulnerability which was only introduced in October.

You don't really have a choice for openssl. 1.1.0 does no longer receive any support and 1.0.2 is paid only.
