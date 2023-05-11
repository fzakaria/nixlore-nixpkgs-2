From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11/hardware/libinput: enable by default
Date: Thu, 11 May 2023 14:09:59 +0000
Message-ID: <231293.r1422688637@nixpkgs.nixlore.dev>
In-Reply-To: <231293@nixpkgs.nixlore.dev>
References: <231293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231293#pullrequestreview-1422688637
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The breakage potential is very low, system rollbacks are possible. We should test this ASAP until the release and we should revert it without any hesitation in case of non-trivial breakage noticed.

Reviewed-by: RaitoBezarius <RaitoBezarius@users.noreply.github.com>
