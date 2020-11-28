From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GH Action: merge staging(-next) periodically
Date: Sat, 28 Nov 2020 13:26:40 +0000
Message-ID: <105153.rc532040177@nixpkgs.nixlore.dev>
In-Reply-To: <105153.patch.318f9290475f@nixpkgs.nixlore.dev>
References: <105153@nixpkgs.nixlore.dev> <105153.patch.318f9290475f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105153#discussion_r532040177
X-GitHub-Login: Mic92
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

How about sending merge conflicts notifications to IRC?
