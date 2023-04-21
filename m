From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ruff-lsp: init at 0.0.24
Date: Fri, 21 Apr 2023 09:22:06 +0000
Message-ID: <214720.c1517537681@nixpkgs.nixlore.dev>
In-Reply-To: <214720@nixpkgs.nixlore.dev>
References: <214720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214720#issuecomment-1517537681
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well @kalekseev, we might then want to add
`doCheck = stdenv.isDarwin;` then. Or maybe disable them completely.
