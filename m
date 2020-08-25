From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: pending-{set,clear}
Date: Tue, 25 Aug 2020 06:49:12 +0000
Message-ID: <96056.rc476215179@nixpkgs.nixlore.dev>
In-Reply-To: <96056.rc475936609@nixpkgs.nixlore.dev>
References: <96056@nixpkgs.nixlore.dev> <96056.rc475936609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96056#discussion_r476215179
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pending-set.yml b/.github/workflows/pending-set.yml
> @@ -0,0 +1,29 @@
> [...]
> +        ./github-status-updater_linux_amd64 \
> +          -action update_state \
> +          -token "$GITHUB_TOKEN" \
> +          -owner NixOS \
> +          -repo nixpkgs \
> +          -state failure \
> +          -context "Wait for ofborg" \
> +          -description "This failed status will be cleared when ofborg finishes eval." \

Does this failure state triggers an email?
