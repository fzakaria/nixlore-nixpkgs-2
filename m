From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GH Action: merge staging(-next) periodically
Date: Sat, 28 Nov 2020 14:54:55 +0000
Message-ID: <105153.rc532048688@nixpkgs.nixlore.dev>
In-Reply-To: <105153.rc532040177@nixpkgs.nixlore.dev>
References: <105153@nixpkgs.nixlore.dev> <105153.rc532040177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105153#discussion_r532048688
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/merge-staging.yml b/.github/workflows/merge-staging.yml
> @@ -0,0 +1,30 @@
> +name: "merge staging(-next)"
> +
> +on:
> +  schedule:
> +    # * is a special character in YAML so you have to quote this string
> +    # Merge every 6 hours
> +    - cron:  '* */6 * * *'

That's a good idea. Notifying on IRC could be done with e.g. https://github.com/marketplace/actions/irc-message-action
