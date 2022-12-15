From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ledger-live-desktop: 2.50.0 -> 2.50.1
Date: Thu, 15 Dec 2022 14:14:46 +0000
Message-ID: <205889.c1353160279@nixpkgs.nixlore.dev>
In-Reply-To: <205889@nixpkgs.nixlore.dev>
References: <205889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205889#issuecomment-1353160279
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @MGenerowicz .

I think one of the issues you are having is that you are using your own `master` branch to push changes to the nixpkgs. Usually we have to create a branch based on the upstream `master` branch (the `master` branch from `NixOS/nixpkgs`, not from `MGenerowicz/nixpkgs`). This is usually not a problem, but I saw that you made changes to your fork's `master` branch.

I'll write to you once I finish work, perhaps it would help to start from scratch if you're OK with that (create a new fork and set up the branches).
