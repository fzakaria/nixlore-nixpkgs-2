From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stale bot: even more TL;DR
Date: Sat, 24 Oct 2020 20:17:55 +0000
Message-ID: <101320.rc511510354@nixpkgs.nixlore.dev>
In-Reply-To: <101320.rc511217562@nixpkgs.nixlore.dev>
References: <101320@nixpkgs.nixlore.dev> <101320.rc511217562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101320#discussion_r511510354
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/STALE-BOT.md b/.github/STALE-BOT.md
> @@ -0,0 +1,36 @@
> [...]
> +5. If all you need is a merge, check the git history to find and [request reviews](https://docs.github.com/en/github/collaborating-with-issues-and-pull-requests/requesting-a-pull-request-review) from people who usually merge related contributions.
> +
> +## Issue author suggestions
> +
> +1. If it is resolved (either for you personally, or in general), please consider closing it.
> +2. If this might still be an issue, but you are not interested in promoting its resolution, please consider closing it while encouraging others to take over and reopen an issue if they care enough.
> +3. If you still have interest in resolving it, try to ping somebody who you believe might have an interest in the topic. Consider discussing the problem in [our Discourse Forum](https://discourse.nixos.org/).
> +4. As with all open source projects, your best option is to submit a Pull Request that addresses this issue. We :heart: this attitude!

I think I'm reacting to this section being a little vague, but it probably does have to be a little vague to cover the different kinds of issue and reasons it may be open.

I'm not sure this thought should hold it up, here. I don't feel compelled to rephrase anything, and I suspect it would be hard to address without turning this a flowchart where we can give more situational recommendations without overwhelming people? I sketched out something like the below on a piece of paper:

- what kind of issue is this?
   - bug/break
      - can you confirm it still exists in (nixpkgs unstable? master?)?
         - no, it doesn't
            - ok--please close it
         - no, I can't (I no longer use Nix, or NixOS, or this specific package? I don't have time/interest?)
            - ok--please close it, but mention anyone else who chimed in to say "me too" so that they can open an issue if they want.
         - yes, I can
            - ok, please comment confirming you still see the problem with a fresh copy of the output from `nix-info -m`
            - here are a few more ways you can help us resolve this issue faster
               - give solving the issue a try! someone on IRC or discourse may be able to help you if you're stuck...
               - add a test that will break until this issue is fixed...
               - advocacy instructions: how to fish around for interested parties on GH and/or discourse
   - suggestion/request (package request, version updates, ...?)
      - do you still want/need/care about this?
         - yes
            - suggest pitching in
            - advocacy instructions
         - no
            - please close it, encourage others who indicated interest to take it up
