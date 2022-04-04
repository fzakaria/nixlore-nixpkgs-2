From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 09:04:46 +0000
Message-ID: <167016.c1087299752@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1087299752
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changed top level attributes. Now all other expressions need to be fixed up
- cudnn now supports multiple versions. Note I am using `cudnn_{major}_{minor}_{patch}` as attribute name. If we want this for cutensor as well then we can easily do that.
- updated katago expression to show how `cudaPackages` can be used
