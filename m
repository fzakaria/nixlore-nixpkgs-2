From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sun, 28 Aug 2022 02:09:06 +0000
Message-ID: <177578.c1229357493@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#issuecomment-1229357493
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lihop Locally, I've resolved the glue version issue by just hard-coding it in a patch like you suggested.  I'll keep working on it though, because I want to try to automate obtaining that version to some degree...

However, when testing it, I found that the exported project gives a new error:
```
ERROR: Mono: Core API hash mismatch.
   at: _init_godot_api_hashes (modules/mono/mono_gd/gd_mono.cpp:515)
```

I'm not sure yet how to resolve this one...  The game actually ran, though, and the error just showed up in the console I ran it from, so I'm not sure how important this is.

Also, this error only seems to happen if the "Export With Debug" option was enabled.

I've pushed my changes for now, though I fully intend to make more changes as well as re-write branch history again...
