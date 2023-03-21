From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.core: avoid unnecessary dependency on texlinks
Date: Tue, 21 Mar 2023 19:07:33 +0000
Message-ID: <222323.c1478442733@nixpkgs.nixlore.dev>
In-Reply-To: <222323@nixpkgs.nixlore.dev>
References: <222323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222323#issuecomment-1478442733
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > to hash texdoc, you need bin.core
> 
> Is that hash even reproducible then?

Yes, we patched the upstream texdoc to ensure reproducibility of the thing we do in `texdoc.postUnpack`.
