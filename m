From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yuzu-{ea,mainline}: {2901,1131} -> {2907,1137}
Date: Thu, 18 Aug 2022 19:28:39 +0000
Message-ID: <186683.c1219868697@nixpkgs.nixlore.dev>
In-Reply-To: <186683@nixpkgs.nixlore.dev>
References: <186683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186683#issuecomment-1219868697
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that https://github.com/yuzu-emu/yuzu/pull/8104 is finally merged, we dont need the `yuzu-free-icons` patch anymore :)

After taking a look at [repology](https://repology.org/projects/?search=yuzu&maintainer=&category=&inrepo=&notinrepo=&repos=&families=&repos_newest=&families_newest=) I noticed other package repos call the early access package `yuzu-early-access`, and I do think its a bit more clear. I've renamed ours as well. While I was at it I converted the `yuzu` alias to a throw, its quite old now.
