From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Tue, 22 Dec 2020 21:15:39 +0000
Message-ID: <89793.c749779576@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-749779576
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am testing this with https://github.com/NixOS/nixpkgs/pull/104091 and apparently guile_1_8 with gcc10 does not build as a PIE, but requires other security flags enabled to build which is rather weird. With gcc9 it builds as a PIE. Ignore what I posted; I will fix this in https://github.com/NixOS/nixpkgs/pull/104091.
