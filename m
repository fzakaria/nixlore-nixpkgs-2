From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sophus: init at 1.22.10
Date: Mon, 04 Mar 2024 14:19:47 +0000
Message-ID: <229391.c1976687201@nixpkgs.nixlore.dev>
In-Reply-To: <229391@nixpkgs.nixlore.dev>
References: <229391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229391#issuecomment-1976687201
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found a work around for this, maybe try to build with the cmake flags `-DBUILD_SOPHUS_TESTS=OFF` and `-DBUILD_SOPHUS_EXAMPLES=OFF`.
