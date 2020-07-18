From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedora-coreos-config-transpiler: use upstream vendor
Date: Sat, 18 Jul 2020 11:30:50 +0000
Message-ID: <93392.c660469404@nixpkgs.nixlore.dev>
In-Reply-To: <93392@nixpkgs.nixlore.dev>
References: <93392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93392#issuecomment-660469404
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not really familiar with the Go ecosystem myself, I added the `vendorSha256` because @flokli recommended it [here](https://github.com/NixOS/nixpkgs/pull/91057#discussion_r442499270). What are the differences between having `vendorSha256 = null` vs `deleteVendor = true`?
