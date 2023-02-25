From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: fix eval
Date: Sat, 25 Feb 2023 04:29:20 +0000
Message-ID: <218070.c1444987834@nixpkgs.nixlore.dev>
In-Reply-To: <218070@nixpkgs.nixlore.dev>
References: <218070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218070#issuecomment-1444987834
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Broken in https://github.com/NixOS/nixpkgs/pull/217870 (specifically, https://github.com/NixOS/nixpkgs/commit/5110d8b6fbc59aecb01dbe4252f8330559a3f9a4 most likely).

I wonder how OfBorg's eval checks even passed for this -- unless this set isn't included for whatever reason?
