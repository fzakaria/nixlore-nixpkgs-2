From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Experiment: CODENOTIFY
Date: Tue, 18 Jan 2022 01:31:25 +0000
Message-ID: <155440.rc786359324@nixpkgs.nixlore.dev>
In-Reply-To: <155440.rc786355032@nixpkgs.nixlore.dev>
References: <155440@nixpkgs.nixlore.dev> <155440.rc786355032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155440#discussion_r786359324
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/codeowners.yml b/.github/workflows/codeowners.yml
> @@ -0,0 +1,19 @@
> +name: Ping maintainers
> +
> +on:
> +  pull_request:
> +    types: [opened, synchronize, ready_for_review]
> +  push:

Does this action request reviews or post comments?

`ofborg` used to post comments and it was changed to review requests, IIRC people thought it was too spammy.
