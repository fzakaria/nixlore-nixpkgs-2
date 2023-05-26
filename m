From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam-Run should not depend on Steam
Date: Fri, 26 May 2023 06:49:04 +0000
Message-ID: <232640.c1563888615@nixpkgs.nixlore.dev>
In-Reply-To: <232640@nixpkgs.nixlore.dev>
References: <232640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232640#issuecomment-1563888615
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's time for a fhs-run attribute. Everything appimages need + anything that doesn't add significant cost would be a good starting point. A headless variant for command line tools would also be interesting, but it's harder to define a solid base here IMO.

We currently have multiple of such lists of packages and we ought to deduplicate that.

steam-run would become a specific fhs-run that adds steam and a few game-specific deps in it. Similarly, we could have a lutris-run that might have the same game-specific deps plus some extra for lutris runners.
