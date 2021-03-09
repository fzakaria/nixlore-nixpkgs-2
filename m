From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Tue, 09 Mar 2021 04:30:16 +0000
Message-ID: <114449.rc589933960@nixpkgs.nixlore.dev>
In-Reply-To: <114449.patch.97d330dafb39@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.patch.97d330dafb39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r589933960
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/pop.md b/lib/pop.md
> @@ -0,0 +1,433 @@
> [...]
> +
> +Note that accessing the fields may yield runtime errors if the defaults
> +are not indeed of type `B`. Maybe for typing purposes, we should have separate
> +fields `defaults :: D` and `bottomDefaults :: B`, where `D` is a subtype of `B`,
> +and the `defaults` take precedence from left to right, then if not found
> +the `bottomDefaults` are consulted from right to left.
> +
> +## TODO for POP

Would be good to have in the RFC!
