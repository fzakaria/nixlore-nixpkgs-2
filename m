From: "materusPL" <materusPL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio: symlink libcef instead of copy
Date: Thu, 05 Oct 2023 20:29:59 +0000
Message-ID: <259216.c1749597893@nixpkgs.nixlore.dev>
In-Reply-To: <259216@nixpkgs.nixlore.dev>
References: <259216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259216#issuecomment-1749597893
X-GitHub-Login: materusPL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About libcef directory structure I guess it's question for maintainer @puffnfresh why it's structured like this/ if it can be changed. From my point of view it should be changed if it's used only by obs.

Question about how turning the CEF root into another derivation is supposed to help with patchelfing? obs seems to need libcef during buildtime if browser support is enabled (libcef.so too from what I checked) and it's copying it to output later.
