From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap Reform and aarch64-linux's GCC Upgrade
Date: Sun, 08 Jan 2023 01:13:53 +0000
Message-ID: <208412.c1374678166@nixpkgs.nixlore.dev>
In-Reply-To: <208412@nixpkgs.nixlore.dev>
References: <208412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208412#issuecomment-1374678166
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That obsolete version should not be used for build-time measurements.
> 
> I've completed measurement of the latest version and it does not substantially reduce the required build time (116 vs 103 minutes, compared to 40 before).

This measurement was done against an obsolete commit; please be sure you built from 77c21730c6ce6a0476803978c3e3781112b850e5 -- it is does drastically less rebuilding on aarch64, at the expense of some complexity.
