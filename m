From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camlp4: add new versions
Date: Mon, 29 Nov 2021 19:49:15 +0000
Message-ID: <147452.c981961346@nixpkgs.nixlore.dev>
In-Reply-To: <147452@nixpkgs.nixlore.dev>
References: <147452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147452#issuecomment-981961346
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure I understand the motivation…

Please also fix the assertion in the `lablgtk-extras` package to disable it for OCaml ≥ 4.13 (before adding `camlp4` for OCaml 4.13), thanks.
