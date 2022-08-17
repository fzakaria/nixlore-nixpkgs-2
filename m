From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fwupd: migrate to uefi_capsule.conf
Date: Wed, 17 Aug 2022 19:13:33 +0000
Message-ID: <187153.c1218395096@nixpkgs.nixlore.dev>
In-Reply-To: <187153@nixpkgs.nixlore.dev>
References: <187153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187153#issuecomment-1218395096
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently made a change that enabled udisks2 when fwupd is also enabled, since upstream seemed to assume that.

I prefer what you suggest here, since it means one less service needs to be running for fwupd to work, but do you know which approach is more correct?
