From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Tue, 09 Mar 2021 04:29:52 +0000
Message-ID: <114449.rc589933654@nixpkgs.nixlore.dev>
In-Reply-To: <114449.patch.97d330dafb39@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.patch.97d330dafb39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r589933654
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/pop.md b/lib/pop.md
> @@ -0,0 +1,433 @@
> [...]
> +
> +   type Proto = A: B: A B -> A | A <: B;
> +
> +An `Extension A B` is a notional type for prototype extensions yielding
> +overrides to a super object of type `B` sufficient to turn it into
> +an object of type `A`:
> +
> +   type Extension = A: B: Exists C: A B -> C | B // C <: A <: B;

Perhaps explain a bit about the use of existential types here or use `forall`
