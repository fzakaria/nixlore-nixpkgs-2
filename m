From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hdf5: make possible to use the v1.10 API
Date: Sun, 04 Apr 2021 11:24:44 +0000
Message-ID: <118454.c813016540@nixpkgs.nixlore.dev>
In-Reply-To: <118454@nixpkgs.nixlore.dev>
References: <118454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118454#issuecomment-813016540
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to target `staging-next`.

pandas segfaults in a tables test. tables is the pytables package that uses hdf5. https://hydra.nixos.org/build/140676472
