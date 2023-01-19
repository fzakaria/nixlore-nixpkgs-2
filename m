From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: make extender available on self-references
Date: Thu, 19 Jan 2023 06:27:51 +0000
Message-ID: <210976.c1396497613@nixpkgs.nixlore.dev>
In-Reply-To: <210976@nixpkgs.nixlore.dev>
References: <210976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210976#issuecomment-1396497613
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this one certainly seems like the most minimal / cleanest of the three PRs to me (but of course I'm biased because I wrote it :smile:).

My goal here was less ambitious than @ncfavier's: I seek only to make the `final` reference actually _be_ a reference to the final attribute set, as opposed to a truncated version that is missing the `extend` function that it's supposed to have.

I am not trying to replace the `lib` that will be passed to other modules from within a module, I'm just trying to make a _new_ `lib` locally that has been extended.

Perhaps this PR might be less contentious than the others due to the fact that is pretty much a pure bugfix?
