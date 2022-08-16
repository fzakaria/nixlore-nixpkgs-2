From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Tue, 16 Aug 2022 22:53:43 +0000
Message-ID: <177578.c1217250356@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#issuecomment-1217250356
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lihop As I mentioned before, I'm not too experienced with Godot.  I actually started working on adding mono builds to nixpkgs _because_ i want to start learning the engine and would prefer to use C#.  So please forgive my ignorance ...

I'm not really sure how the export templates are used exactly, but I would guess you should use the ones built by the godot-mono-export-templates derivation, rather than ones downloaded from somewhere.  Have you tried those, and do they work any better?  I'll figure out how to use export templates and see if I can get it working at some point...
