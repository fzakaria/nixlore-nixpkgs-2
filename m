From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vala doesn't cross-compile
Date: Sun, 26 Jul 2020 09:30:30 +0000
Message-ID: <93248.c663965083@nixpkgs.nixlore.dev>
In-Reply-To: <93248@nixpkgs.nixlore.dev>
References: <93248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93248#issuecomment-663965083
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, perhaps it needs to be in both `nativeBuildInputs` and `buildInputs`. The former for the `valac` compiler, the latter for obtaining the `vapidir` variable from a `.pc` file to find out where to install it on host platform.

cc @Ericson2314
