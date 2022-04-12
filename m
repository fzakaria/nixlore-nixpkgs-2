From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging] gfortran: default to same gcc version as stdenv
Date: Tue, 12 Apr 2022 03:19:24 +0000
Message-ID: <148539.c1095915504@nixpkgs.nixlore.dev>
In-Reply-To: <148539@nixpkgs.nixlore.dev>
References: <148539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148539#issuecomment-1095915504
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tpwrules thanks for reporting, I've made mpich only build with -fallow-argument-mismatch for gfortran 10+. Latest mpich does seem to solve the issue but I'd rather keep this PR narrow in focus.
