From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Wed, 07 Dec 2022 22:07:50 +0000
Message-ID: <175649.c1341655968@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1341655968
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, that's not really ideal. Does that mean all things need to be converted to env before this works properly at all? thinkingraised_eyebrow

only if __structuredAttrs is enabled
i've specialcased system pname name version for substituteAll so they won't have to be added to the env attrset
