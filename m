From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/parse: stop considering armv8a able to execute armv7l
Date: Sat, 04 Mar 2023 14:13:07 +0000
Message-ID: <211950.c1454753218@nixpkgs.nixlore.dev>
In-Reply-To: <211950@nixpkgs.nixlore.dev>
References: <211950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211950#issuecomment-1454753218
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC it's one of the main reasons why we don't build aarch32 stuff on Hydra.  Our usual aarch64 machines don't have the capability.
