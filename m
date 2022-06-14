From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emscripten: 3.0.0 -> 3.1.12
Date: Tue, 14 Jun 2022 14:52:58 +0000
Message-ID: <175358.c1155303213@nixpkgs.nixlore.dev>
In-Reply-To: <175358@nixpkgs.nixlore.dev>
References: <175358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175358#issuecomment-1155303213
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/emscripten-core/emscripten/issues/10072, emscripten expects tip-of-tree llvm. I see that you bumped llvm to 14 -- is there any chance that this is a yet-unresolved llvm issue? It strikes me as generally unlikely, but at the moment I can't figure out why this error would be re-cropping up under llvm 14, and @gracicot's already followed up with all the obvious leads for similar issues.
