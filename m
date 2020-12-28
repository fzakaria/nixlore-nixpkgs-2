From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pineapple: init at 1174
Date: Mon, 28 Dec 2020 02:37:58 +0000
Message-ID: <99656.c751553710@nixpkgs.nixlore.dev>
In-Reply-To: <99656@nixpkgs.nixlore.dev>
References: <99656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99656#issuecomment-751553710
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @IvarWithoutBones since `yuzu` was merged do we still need this PR?

This is the `early-access` branch, i believe it's still nice to have. This gets features quicker than mainline yuzu.

The reason we're currently not building from source is that the sourcecode is not easily accessible, it's on this service called Anonfiles which sounds a little too sketchy and nonreproducible to fetch from. I'm currently in touch with pineapple's maintainers, hoping I can help them make the sourcecode available on Github.

I've also just updated the package to the latest available version.
