From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.Libsystem: add missing modulemaps
Date: Fri, 12 Aug 2022 16:06:45 +0000
Message-ID: <186251.c1213277367@nixpkgs.nixlore.dev>
In-Reply-To: <186251@nixpkgs.nixlore.dev>
References: <186251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186251#issuecomment-1213277367
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes sense to me. I learned what the modules/modulemaps do from here: https://clang.llvm.org/docs/Modules.html

Since the extra files are copied from the sdk,  I wonder if a separate package would provide the same benefits and avoid a rebuild. On the other hand, we're probably not too many years away from something using the same modules from C, so being in the default package makes sense.

I'll try to give it a go on Intel tomorrow.
