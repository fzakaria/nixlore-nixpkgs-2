From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 07 Jan 2021 13:42:05 +0000
Message-ID: <108423.c756123457@nixpkgs.nixlore.dev>
In-Reply-To: <108423@nixpkgs.nixlore.dev>
References: <108423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108423#issuecomment-756123457
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building of Python wheels is broken on darwin, almost certainly due to 1a65c5df5f98 / https://github.com/NixOS/nixpkgs/pull/98915. Hopefully worked around with https://github.com/NixOS/nixpkgs/pull/108670.
