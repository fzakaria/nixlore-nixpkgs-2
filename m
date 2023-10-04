From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos/systemd: don't require network-online.target for multi-user.target
Date: Wed, 04 Oct 2023 08:08:09 +0000
Message-ID: <258680.rc1345380631@nixpkgs.nixlore.dev>
In-Reply-To: <258680.rc1345376695@nixpkgs.nixlore.dev>
References: <258680@nixpkgs.nixlore.dev> <258680.rc1345376695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258680#discussion_r1345380631
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -91,6 +91,10 @@
>  
>  ## Backward Incompatibilities {#sec-release-23.11-incompatibilities}
>  
> +- `multi-user.target` no longer depends on `network-online.target`.
> +  This will potentially break services that assumed this was the case in the past.
> +  This was changed for consistency with other distributions as well as improved boot times.

bluh. will do this once more is done, i rebased quite recently onto nixos-unstable to try to get hydra to have more stuff in the cache so that we can get it to tell us about failed tests.
