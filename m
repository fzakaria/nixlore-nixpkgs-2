From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 12 Sep 2022 01:41:44 +0000
Message-ID: <177578.c1243115213@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#issuecomment-1243115213
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a script to automatically update the glue version in the gen_cs_glue_version.py file.  I also rebased my updates (and resolved conflicts) onto the recent changes to godot in master.  @MatthewCroughan and @leiserfg:  Adding you in case you want to review my incorporation of your changes (and anything else in this PR if you want).  I'm unable to test the wrapProgram change you made because the audio works with or without it on my machine.
