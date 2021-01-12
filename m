From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Tue, 12 Jan 2021 21:09:55 +0000
Message-ID: <108063.c758996971@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#issuecomment-758996971
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if I'm misunderstanding flokli's comment about compilers, but if we eventually adopt mmdoc, then we'd be depending on a C compiler by having cmark-gfm as a dependency, so using C for mmdoc shouldn't add anything.
