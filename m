From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frr: fix cross compilation
Date: Thu, 05 Oct 2023 13:02:20 +0000
Message-ID: <259174.c1748855854@nixpkgs.nixlore.dev>
In-Reply-To: <259174@nixpkgs.nixlore.dev>
References: <259174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259174#issuecomment-1748855854
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is protobufc needed in both nativeBuildInputs AND buildInputs? Or just in nativeBuildInputs?

protobufc is runtime dependency -> buildInputs, as well as a compiler for protobuf files to C during compile time -> nativeBuildInputs.
