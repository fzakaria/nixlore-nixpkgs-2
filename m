From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDotnetModule: use platform-agnostic cp format
Date: Mon, 01 Aug 2022 09:53:34 +0000
Message-ID: <184499.c1200977887@nixpkgs.nixlore.dev>
In-Reply-To: <184499@nixpkgs.nixlore.dev>
References: <184499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184499#issuecomment-1200977887
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it'd be useful to include coreutils manually, to avoid issues like these in the future. Using platform agonistic fixes like this seem a bit fragile to me.
