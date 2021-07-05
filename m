From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yuzu-mainline doesn't build on 21.05
Date: Mon, 05 Jul 2021 22:06:23 +0000
Message-ID: <128239.c874347259@nixpkgs.nixlore.dev>
In-Reply-To: <128239@nixpkgs.nixlore.dev>
References: <128239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128239#issuecomment-874347259
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite sure what the cause of this issue is, but updating the package seems to have fixed it. The latest version of yuzu depends on `fmt` 8.0.0+, which currently isn't in nixpkgs. 

I'll PR some updates + fixes for the latest version of yuzu when #129378 gets merged.
