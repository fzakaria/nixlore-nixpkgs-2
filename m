From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stale bot: even more TL;DR
Date: Sat, 24 Oct 2020 00:23:06 +0000
Message-ID: <101320.rc511209028@nixpkgs.nixlore.dev>
In-Reply-To: <101320.patch.27510ad13fa4@nixpkgs.nixlore.dev>
References: <101320@nixpkgs.nixlore.dev> <101320.patch.27510ad13fa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101320#discussion_r511209028
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/stale.yml b/.github/stale.yml
> @@ -1,41 +1,9 @@
> [...]
> -    The community would appreciate your effort in checking if the issue is still valid. If it isn't, please close it.
> -
> -    If the issue persists, and you'd like to remove the stale label, you simply need to leave a comment. Your comment can be as simple as "still important to me". If you'd like it to get more attention, you can ask for help by searching for maintainers and people that previously touched related code and @ mention them in a comment. You can use [Git blame](https://git-scm.com/docs/git-blame) or [GitHub's web interface](https://docs.github.com/en/github/managing-files-in-a-repository/tracking-changes-in-a-file) on the relevant files to find them.
> -
> -    Lastly, you can always ask for help at [our Discourse Forum](https://discourse.nixos.org/) or at [#nixos' IRC channel](https://webchat.freenode.net/#nixos).
> -
> -# Comment to post when closing a stale issue. Set to `false` to disable
> +markComment: inactive 180 days → stale; I will not close. New to stale bot? See [Nixpkgs stale bot info](https://github.com/NixOS/nixpkgs/blob/master/.github/STALE-BOT.md).

```suggestion
markComment: When an issue or PR is inactive for 180 days, I label it stale. I will not close it, and I'll remove the label if anyone replies. Need help? Read my [recommendations for stale Nixpkgs issues & PRs](https://github.com/NixOS/nixpkgs/blob/master/.github/STALE-BOT.md).
```
Hopefully this is a bit of a Goldilocks zone? I'm trying to hit a few things:
- friendly and helpful
- to-the-point
- not requiring a click for the PR/issue fountain-of-youth (it seems possible you're very-intentionally trying to make them click for this, though--so it may be worth haggling over! :)
