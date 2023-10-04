From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos/systemd: don't require network-online.target for multi-user.target
Date: Wed, 04 Oct 2023 09:11:15 +0000
Message-ID: <258680.rc1345468871@nixpkgs.nixlore.dev>
In-Reply-To: <258680.rc1345376695@nixpkgs.nixlore.dev>
References: <258680@nixpkgs.nixlore.dev> <258680.rc1345376695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258680#discussion_r1345468871
X-GitHub-Login: rnhmjoj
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

You should stuff your changes in a random position to avoid conflicts; the entries will be reordered anyway later, during the release process.
