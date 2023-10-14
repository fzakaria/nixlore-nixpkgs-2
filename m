From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Sat, 14 Oct 2023 21:45:02 +0000
Message-ID: <255998.c1763188984@nixpkgs.nixlore.dev>
In-Reply-To: <255998@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#issuecomment-1763188984
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tensorflow builds fine for me on x86, with and without CUDA.
If all the versions/flavors build fine, I would plead to merge this ASAP.
Indeed, several packages are broken as they depend on TF. Furthermore, this could let us update many packages in the python ecosystem.
