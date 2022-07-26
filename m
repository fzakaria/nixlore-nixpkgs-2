From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscriptenStdenv: document .emscriptencache
Date: Tue, 26 Jul 2022 13:40:20 +0000
Message-ID: <181363.c1195499651@nixpkgs.nixlore.dev>
In-Reply-To: <181363@nixpkgs.nixlore.dev>
References: <181363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181363#issuecomment-1195499651
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm inclined to hold off on the cross-compilation target for now, if only because there's still just so many edge cases. I've been trying to get one library (with two dependencies) to compile with emscripten to wasm for the past few months, and anything around I/O or threads etc still involves so much care and small little settings that I'm not sure that an abstraction will do any would-be transpilers any favors just yet. Perhaps `wasm-sdk` can play that role in the meantime, for anyone who can accept its much stricter limitations?
