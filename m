From: "Niki4tap" <Niki4tap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It is too easy to feed wrong hash into `fetchpatch`
Date: Thu, 17 Aug 2023 13:04:15 +0000
Message-ID: <249641.c1682250858@nixpkgs.nixlore.dev>
In-Reply-To: <249641@nixpkgs.nixlore.dev>
References: <249641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249641#issuecomment-1682250858
X-GitHub-Login: Niki4tap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed the title, feel free to remove the bug label and put it as a question instead. I still think that this pitfall is **too** easy to fall into. And I also don't think there are ways to test if the hashes you input into the fetchers are correct or not, unless you go over all FODs manually and rebuild them.

Also the dwm patch example should be fixed, but that's for a different issue I guess.
