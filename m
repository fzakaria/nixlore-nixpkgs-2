From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emscripten: 3.1.24 -> 3.1.39, binaryen: 112 -> 113
Date: Thu, 04 May 2023 13:04:48 +0000
Message-ID: <229718.c1534747087@nixpkgs.nixlore.dev>
In-Reply-To: <229718@nixpkgs.nixlore.dev>
References: <229718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229718#issuecomment-1534747087
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius Per my comment in the llvm 17 thread, it looks like bumping to 16 isn't a smooth ride. It's possible that one of the 16 point releases will resolve some of the issues. I should note that emscripten's been on the LLVM 17.0.0 trunk since 3.1.31, so there's no reason to expect that 16 can/should necessarily work better than 15 at the moment. If it's okay with you, it seems like it'd be better to get this bumped to 3.1.36 using a patched LLVM 15 rather than having this stuck on a moderately-old 2022 emscripten release. Then, as I work on 3.1.37+, I'll see what else I need to back port from later 16 point releases or 17 trunk to get this working on 16/17.
