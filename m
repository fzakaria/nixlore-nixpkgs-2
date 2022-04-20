From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix python3Packages.jaxlibWithCuda
Date: Wed, 20 Apr 2022 20:06:37 +0000
Message-ID: <169279.c1104409800@nixpkgs.nixlore.dev>
In-Reply-To: <169279@nixpkgs.nixlore.dev>
References: <169279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169279#issuecomment-1104409800
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, I think it means that we should pin gcc10 for cudaPackages_11_{4,5} and gcc11 for cudaPackages_11_6 and try to up the defaults to cudaPackages = cudaPackages_11 = cudaPackages_11_6. It's time!

Yeah, that's not a bad idea. I hadn't considered that!
