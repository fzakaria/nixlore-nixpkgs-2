From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fwupd: migrate to uefi_capsule.conf
Date: Thu, 18 Aug 2022 17:41:35 +0000
Message-ID: <187153.c1219761582@nixpkgs.nixlore.dev>
In-Reply-To: <187153@nixpkgs.nixlore.dev>
References: <187153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187153#issuecomment-1219761582
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault sorry, I don't know which one is more correct. I just ran in to the issue and [found the solution on the fwupd wiki](https://github.com/fwupd/fwupd/wiki/PluginFlag:esp-not-found).

Like you, I'd prefer fewer dependencies. It appears `udisks2` was default-disabled as it might not be wanted on non-desktop machines. It seems `fwupd` might still be commonly wanted on those machines.

As for if adding `fwupd` you default-include `udisks2`, :shrug:.
