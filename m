From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 2.2.6 -> 2.2.9
Date: Sun, 02 Oct 2022 18:33:39 +0000
Message-ID: <193991.c1264706230@nixpkgs.nixlore.dev>
In-Reply-To: <193991@nixpkgs.nixlore.dev>
References: <193991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193991#issuecomment-1264706230
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Are there any known issues with 2.2.9 or should we just skip 2.2.8? I think we keep old versions mostly in the «ouch, why doesn't this work on a newer version» situations, and SBCL tries to have these more rarely than every release.
>
>I'm happy to only introduce 2.2.9, people using nixpkgs master by definition currently aren't using 2.2.7 nor 2.2.8 so that's fine. I'll remove them.
>
>Now that I have your attention, what do you think of refactoring this code to look more like scala and have a 2.x.nix file that unifies all versions, with a versionmap inside, like scala?
>
>I'll do it in a separate PR. It would also make it easier (potentially) to use a custom sbcl if someone really needed to.

Yeah, it's also that re-checking what are the current problems and should we drop all the old versions takes noticeably more time than updating, so it got a bit out of hand. I guess if it simplifies overriding (and presumably yields zero rebuilds), it's good…
