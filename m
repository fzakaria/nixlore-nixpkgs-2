From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-mainline: 1014 -> 1088
Date: Thu, 14 Jul 2022 18:34:18 +0000
Message-ID: <181458.c1184772626@nixpkgs.nixlore.dev>
In-Reply-To: <181458@nixpkgs.nixlore.dev>
References: <181458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181458#issuecomment-1184772626
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This does not update yuzu-ea, since it currently does not build because of https://github.com/yuzu-emu/yuzu/pull/8508#issuecomment-1178789727.

I had the idea to update these packages a few days ago as well and noticed this problem too, I've already reported it to pineapple devs. Maybe we could add `-Wno-conversion` to `cmakeFlags` to fix it in the meantime?
