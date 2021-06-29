From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strip-nondeterminism: file to propagatedBuildInput
Date: Tue, 29 Jun 2021 06:49:50 +0000
Message-ID: <128474.r694647776@nixpkgs.nixlore.dev>
In-Reply-To: <128474@nixpkgs.nixlore.dev>
References: <128474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128474#pullrequestreview-694647776
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* Confirmed the problem (in a `nix-shell -p strip-nondeterminism --pure`)
* Confirmed the solution  (in a `nix-shell -p strip-nondeterminism --pure -I nixpkgs=/path/to/this/pr`)

:+1:

Reviewed-by: raboof <raboof@users.noreply.github.com>
