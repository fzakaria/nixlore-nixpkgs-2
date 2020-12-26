From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smallstep: 0.13.3 -> 0.14.6
Date: Sat, 26 Dec 2020 23:56:48 +0000
Message-ID: <93711.c751408487@nixpkgs.nixlore.dev>
In-Reply-To: <93711@nixpkgs.nixlore.dev>
References: <93711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93711#issuecomment-751408487
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds on darwin, the error shown is because nixpkgs-review uses sandboxed builds and the tests fail wanting networking with loopback (allowed on sanbox). 
Sandboxing is not fully functional on darwin, so I think we can safely ignore it.
