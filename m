From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Tue, 05 Apr 2022 18:10:30 +0000
Message-ID: <167016.c1089136715@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1089136715
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added `cuda-samples` and `cuda-library-samples`. 
- Split the code up into multiple extensions. 
- Introduced hook that runs addOpenGLpath on all files in $out.
- Added some docs on how to use the package set as well. 

I intend to merge this soon, but, don't be surprised if there is a regression because I accidentally forgot to update a hash or something somewhere.
