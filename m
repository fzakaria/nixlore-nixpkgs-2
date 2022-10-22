From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayqt, qtgreet: init
Date: Sat, 22 Oct 2022 14:27:02 +0000
Message-ID: <195371.rc1002494697@nixpkgs.nixlore.dev>
In-Reply-To: <195371.rc1002210436@nixpkgs.nixlore.dev>
References: <195371@nixpkgs.nixlore.dev> <195371.rc1002210436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195371#discussion_r1002494697
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/greetd/qtgreet/default.nix b/pkgs/applications/display-managers/greetd/qtgreet/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  qtbase,
> +  json_c,
> +  wlroots,
> +  wayqt,
> +  wayland,
> +  pixman
> +}:

I'm not talking about automation, I'm talking about preference. Until we have decided on one set of answers to the stylistic options that do exist, there is no point in *mandating* one option over the other.

You can absolutely express your subjective preferences but it's a nitpick at most and not at all a reason to block a PR.

If I was touching existing code, I would continue its style and not suddenly use a different one or reformat everything for a few lines of my own. I'd be fully with you if that were the case.  
This is entirely new code however.

Alejandra evaluated style from scratch without letting existing code influence the decision (much). Where it does things differently than what's often used in Nixpkgs, that's usually for good reason, not to be contra.  
I once held a strong preference for leading commas in function args too but trailing comma style has objective upsides and I think those are more important than my subjective preference.

PS: I don't actually use Alejandra.
