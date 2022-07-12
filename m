From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Tue, 12 Jul 2022 01:04:56 +0000
Message-ID: <177538.c1181200165@nixpkgs.nixlore.dev>
In-Reply-To: <177538@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#issuecomment-1181200165
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also strictDeps gobject-introspection native will be broken due to not propagating itself to buildInputs while in nativeBuildInputs when not specified in buildInputs
