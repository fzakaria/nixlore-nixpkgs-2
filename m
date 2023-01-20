From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/make-options-doc: use dummy store for XML conversion
Date: Fri, 20 Jan 2023 15:23:30 +0000
Message-ID: <211648.c1398555054@nixpkgs.nixlore.dev>
In-Reply-To: <211648@nixpkgs.nixlore.dev>
References: <211648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211648#issuecomment-1398555054
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not for home-manager, but potentially for other users of optionsXML. hopefully those don't even exist (and we're very inclined to call optionsJSON, optionsXML etc implementation details of the docs system). but the attribute has been exposed for a while and we don't know who uses it, so there's always a risk.

in this case the risk is more likely on the side of just removing it and waiting for someone to complain than to keep it around for however long yet.
