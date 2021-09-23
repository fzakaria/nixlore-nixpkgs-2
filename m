From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: fix app_id by moving bin/.plasmashell-wrapped to
Date: Thu, 23 Sep 2021 20:43:35 +0000
Message-ID: <139213.c926139549@nixpkgs.nixlore.dev>
In-Reply-To: <139213@nixpkgs.nixlore.dev>
References: <139213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139213#issuecomment-926139549
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't this be better handled at the root location that is checking for binary name?
> 
> In a similar fashion to this one:
> 
> https://github.com/NixOS/nixpkgs/blob/89e9200aa224ae7175a265eba9bdad6f08315cf6/pkgs/desktops/plasma-5/kwin/0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch#L43-L49
> 
> We're likely to play whack-a-mole otherwise.

https://github.com/NixOS/nixpkgs/pull/139213#discussion_r715119377
