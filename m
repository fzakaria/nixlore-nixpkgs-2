From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-{ea,mainline}: {2557,953} -> {2690,992}
Date: Mon, 28 Mar 2022 14:19:29 +0000
Message-ID: <165472.c1080715099@nixpkgs.nixlore.dev>
In-Reply-To: <165472@nixpkgs.nixlore.dev>
References: <165472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165472#issuecomment-1080715099
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adressed CR and updated both branches to their latest versions :+1: 

> SDL being used from nixpkgs makes things less cluttered and also improves compile times. However we should keep an eye on upstream bumping the SDL requirement at which point we have to also upgrade SDL or switch to the bundled SDL again. This isn’t a real problem right now, just a heads up for future updates.

Yep, we already had some issues with that in the past. Hopefully it won't be an issue for a while :)

> The compatibility list is quite large and since it will probably be updated with every update, this will lead to huge changes over time. I don’t know if this causes any problems or is wanted in nixpkgs in general. Sadly, including this is the only option currently possible (and the compatibility list is quite nice, so it should be included). Maybe we should ask upstream if they are willing to provide snapshots of the compatibility list?

I agree, we should definitly communicate this with upstream in the future. I don't think it's a big issue to include the list in nixpkgs for now though, it will probably take upstream a bit (if they're at all interested) to update their infra for this. We also already have tons of lockfiles and such in nixpkgs.

> While the update script works when used standalone, it does not work with the maintainer update script (like with nix-shell maintainers/scripts/update.nix --argstr package yuzu-mainline). Am I doing this wrong or is there something that the maintainer update script expects, that this update script does not implement?

Huh, I'm not entirely sure. I've never really used the script before, and it doesn't seem to throw any errors. Maybe someone else knows?
