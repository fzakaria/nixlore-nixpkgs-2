From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chipsec: don't build kernel module in the Python module
Date: Thu, 15 Jun 2023 09:06:02 +0000
Message-ID: <237803.c1592657253@nixpkgs.nixlore.dev>
In-Reply-To: <237803@nixpkgs.nixlore.dev>
References: <237803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237803#issuecomment-1592657253
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe that chipsec kernel module should be splitted into a separate derivation.

Yes, and it should be part of `kernelPackages`.
