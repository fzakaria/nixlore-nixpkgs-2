From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: add org grammar
Date: Mon, 15 Nov 2021 08:03:40 +0000
Message-ID: <145940.c968627014@nixpkgs.nixlore.dev>
In-Reply-To: <145940@nixpkgs.nixlore.dev>
References: <145940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145940#issuecomment-968627014
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto That's a good idea and I agree with you. However, when I tried it, I get an error in nvim that the 'org' parser could not be found. I don't know why and it seems strange because my understanding is that calling the parser org-nvim is purely a NixOS-thing (i.e. it boils down to a directory name and does not affect the generated parser).
