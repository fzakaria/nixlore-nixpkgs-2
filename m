From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add instructions for reviewer in PR template
Date: Tue, 11 Jul 2023 05:24:50 +0000
Message-ID: <242733.rc1259202767@nixpkgs.nixlore.dev>
In-Reply-To: <242733.rc1259201088@nixpkgs.nixlore.dev>
References: <242733@nixpkgs.nixlore.dev> <242733.rc1259201088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242733#discussion_r1259202767
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -28,6 +28,26 @@ For new packages please briefly describe the package or provide a link to its ho
> [...]
> +$ nix run nixpkgs#nixpkgs-review -- pr PUT_HERE_THE_PR_NUMBER_CF_URL
> +```
> +
> +Then, basic functionalities can be tested using:
> +```
> +$ ./result/YOUR_PROGRAM/bin/YOUR_BINARY
> +```
> +

Similarly, `nixpkgs-review` already did have a command how to run it above near the checkbox, so I'm (personally) not sure about the overall structure of the whole page we're getting here.

EDIT: but perhaps these aspects are better judged by people not knowing how to review, not me.
