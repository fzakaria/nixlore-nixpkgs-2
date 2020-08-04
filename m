From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BLAS/LAPACK switching mechanism does not work
Date: Tue, 04 Aug 2020 08:31:32 +0000
Message-ID: <93977.c668461119@nixpkgs.nixlore.dev>
In-Reply-To: <93977@nixpkgs.nixlore.dev>
References: <93977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93977#issuecomment-668461119
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it's confusing. In other scenarios it has been suggested to put a text file in e.g. `nix-support` describing how it was built, without using store paths. Alternatively, if there is a `dev` output, I suppose it makes it easier to find out from the filesystem.
