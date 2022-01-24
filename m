From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpatch: improve error message when sha256 isnt set
Date: Mon, 24 Jan 2022 19:24:32 +0000
Message-ID: <156561.c1020460489@nixpkgs.nixlore.dev>
In-Reply-To: <156561@nixpkgs.nixlore.dev>
References: <156561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156561#issuecomment-1020460489
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See also #122543.

Ah, I didn't see that PR before. After taking a look at it's comments, I've removed `tmpname` entirely as @roberth suggested. I fail to see any reason why it'd be needed. Any thoughts @jtojnar?

Also did some more formatting cleanup.
