From: "Niki4tap" <Niki4tap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It is too easy to feed wrong hash into `fetchpatch`
Date: Thu, 17 Aug 2023 10:10:29 +0000
Message-ID: <249641.c1682011452@nixpkgs.nixlore.dev>
In-Reply-To: <249641@nixpkgs.nixlore.dev>
References: <249641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249641#issuecomment-1682011452
X-GitHub-Login: Niki4tap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, seems like I'm not the first victim of this confusion, nixpkgs example of dwm patches uses `fetchpatch` with a hash from unprocessed patch, maybe it even works, cannot try right now, but looks like a problem worth solving.

![image](https://github.com/NixOS/nixpkgs/assets/66798058/e874881f-20ec-4c31-adf3-d316ea30b661)
