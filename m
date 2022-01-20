From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-mainline: 844 -> 882
Date: Thu, 20 Jan 2022 21:30:31 +0000
Message-ID: <155091.c1017945079@nixpkgs.nixlore.dev>
In-Reply-To: <155091@nixpkgs.nixlore.dev>
References: <155091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155091#issuecomment-1017945079
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I’ll try to look into this more in the next days and bring this to the attention of pineapple.
>
> For the time being, I think only updating mainline should be okay. After SDL gets updated to 2.0.18 in nixpkgs, the best solution > is to use this instead of the external by passing -DYUZU_USE_EXTERNAL_SDL=OFF. However, I’m not sure if this will be > viable if upstream often requires a recent SDL version that takes a long time to be available in nixpkgs.

Agreed. Although I hope the SDL version in nixpkgs will be recent enough at least for a bit after that PR gets merged, it'll probably just end up breaking in the future as you said. I hope a better upstream fix will be found soon.

This looks good to me :+1:
