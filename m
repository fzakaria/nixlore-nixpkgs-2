From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haste-client: replace bundlerEnv with cleaner bundlerApp
Date: Tue, 19 Jan 2021 20:49:18 +0000
Message-ID: <110006.rc560486328@nixpkgs.nixlore.dev>
In-Reply-To: <110006.patch.1fa89e93d837@nixpkgs.nixlore.dev>
References: <110006@nixpkgs.nixlore.dev> <110006.patch.1fa89e93d837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110006#discussion_r560486328
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/haste-client/Gemfile b/pkgs/tools/misc/haste-client/Gemfile
> @@ -1,2 +1,2 @@
>  source 'https://rubygems.org'

Why did the Gemfile and Gemfile.lock files change permissions to 755 (from 644)?
