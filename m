From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epiphany: 42.0 -> 42.1
Date: Wed, 13 Apr 2022 06:28:24 +0000
Message-ID: <168444.c1097607928@nixpkgs.nixlore.dev>
In-Reply-To: <168444@nixpkgs.nixlore.dev>
References: <168444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168444#issuecomment-1097607928
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, setting default configuration values in a GSettings schema by replacing the schema through `NIX_GSETTINGS_OVERRIDES_DIR` environment variable has the downside that the globally installed package can be older and lack some keys in its schema, which will cause annoying crashes like this. And it is rare enough issue that I was fooled by this several times.
