From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: add extraGrammars attribute
Date: Mon, 14 Mar 2022 08:32:26 +0000
Message-ID: <161456.c1066508754@nixpkgs.nixlore.dev>
In-Reply-To: <161456@nixpkgs.nixlore.dev>
References: <161456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161456#issuecomment-1066508754
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m okay with the extraGrammars attr, not sure about any overlay business. Overlays are only useful if you have grammars feeding as inputs to other grammars, which afaik is not the case with tree-sitter grammars.
