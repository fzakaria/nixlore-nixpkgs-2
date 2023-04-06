From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Thu, 06 Apr 2023 21:08:34 +0000
Message-ID: <224927.c1499633975@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#issuecomment-1499633975
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nviets that should fix the patchelf issues in `cudaPackages_11_8` and `cudaPackages_12`, so you should be able to finish this PR: you re-base on master, and we re-run nixpkgs-review

I'd say we keep waiting for pytorch and such before we do cudaPackages_12
