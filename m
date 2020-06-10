From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: rename 1000101 to b1000101
Date: Wed, 10 Jun 2020 19:59:45 +0000
Message-ID: <90029.c642226084@nixpkgs.nixlore.dev>
In-Reply-To: <90029@nixpkgs.nixlore.dev>
References: <90029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90029#issuecomment-642226084
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should not meta check pick it up? I find not mangling contributor names preferable, even if we used `attrValues { inherit (maintainers) "1000101"; }` everywhere a name starting with number appears.
