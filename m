From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hotspot: Fix Rust demangling support
Date: Sat, 11 Mar 2023 17:50:29 +0000
Message-ID: <220488.c1464962977@nixpkgs.nixlore.dev>
In-Reply-To: <220488@nixpkgs.nixlore.dev>
References: <220488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220488#issuecomment-1464962977
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Check the call site: https://github.com/KDAB/perfparser/blob/ed046d4d8c700cd72aa2c5ccf31211b3eed2a61b/app/demangler.cpp#L39, looks like we may need to handle `libd_demangle.so` too. Another possible fix would be patching the invocation with absolute paths to libraries.

libd_demangle would have to be packaged in nixpkgs at first, presumably by someone who actually cares about D.
