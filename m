From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build environment variables size reaching ARG_MAX limit on musl
Date: Sun, 19 Feb 2023 05:33:06 +0000
Message-ID: <217075.c1435875028@nixpkgs.nixlore.dev>
In-Reply-To: <217075@nixpkgs.nixlore.dev>
References: <217075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217075#issuecomment-1435875028
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

structuredAttrs + https://github.com/NixOS/nixpkgs/pull/205183 will be a start to fixing this
(Haven't checked if we need to or how we could remove nativeBuildInputs and buildInputs from attrs.sh and only have them in attrs.json)
