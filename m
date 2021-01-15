From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: stdenv.lib -> lib
Date: Fri, 15 Jan 2021 08:31:26 +0000
Message-ID: <109425.c760751479@nixpkgs.nixlore.dev>
In-Reply-To: <109425@nixpkgs.nixlore.dev>
References: <109425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109425#issuecomment-760751479
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 I took a look at the changed paths.
> 
>     * worldofgoo is changed because of trailing whitespace in unpackPhase
> 
>     * sil is changed because of trailing whitespace in prePatch
> 
>     * mendeley is changed because of trailing whitespace in installPhase
> 
> 
> None of these changes affect the build in any way.

I am fine with those changes. The would otherwise affect the editorconfig ci check.
