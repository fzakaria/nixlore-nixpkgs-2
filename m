From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-sdk: 2.16 -> 2.21
Date: Thu, 21 Dec 2023 12:30:23 +0000
Message-ID: <254845.c1866167858@nixpkgs.nixlore.dev>
In-Reply-To: <254845@nixpkgs.nixlore.dev>
References: <254845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254845#issuecomment-1866167858
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok everything should be good to go! I've (1) rebased on master, (2) removed the redundant `enableParallelBuilding = true;`, and (3) moved to a more robust approach for stripping `sgx-psw`, where we temporarily move the enclaves out before stripping, then move them back in `postFixup`.
