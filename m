From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Tue, 29 Jun 2021 05:18:02 +0000
Message-ID: <127736.c870244033@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-870244033
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another question I have is the default dependency on readline in oil.
The default version of oil includes interactiveness with a dependency on readline.
I was thinking of splitting oil into "oil-uninteractive" and oil that includes interactiveness.
Most people using oil will want interactiveness, so the default IMO should be to include it. Then in the bootstrap, having an additional dependency being a potential problem, it could use if we end up deciding upon it "oil-uninteractiv" or  "oil-raw", not sure what is the best naming for it.
