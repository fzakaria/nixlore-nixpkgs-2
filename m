From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2022.Q4.4 -> 2023.Q1.1
Date: Thu, 10 Nov 2022 15:46:24 +0000
Message-ID: <200532.c1310490654@nixpkgs.nixlore.dev>
In-Reply-To: <200532@nixpkgs.nixlore.dev>
References: <200532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200532#issuecomment-1310490654
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed to add zlib to the rpath (probably caused by an updated llvm): #200549
