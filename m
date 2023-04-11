From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Tue, 11 Apr 2023 22:16:19 +0000
Message-ID: <224927.c1504198071@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#issuecomment-1504198071
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> will https://github.com/NixOS/nixpkgs/pull/224986 apply to 11_x, too? I was originally having issues with xgboost, and am going to revisit that after I rebase

It makes autoPatchelf pass for `cudaPackages_11_8` and `cudaPackages_12`. These are the only package sets where we've observed that issue so far
