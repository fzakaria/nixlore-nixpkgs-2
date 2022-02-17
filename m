From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] steam: many fixes
Date: Thu, 17 Feb 2022 07:29:32 +0000
Message-ID: <157907.c1042650455@nixpkgs.nixlore.dev>
In-Reply-To: <157907@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907#issuecomment-1042650455
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, unlike @tfmoraes, it does load and I can start up a Proton game but it uses llvmpipe (software rendering) which is incredibly slow. Reverting NixOS/nixpkgs#158276 does fix it.
