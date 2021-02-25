From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically update nodePackages
Date: Thu, 25 Feb 2021 11:45:26 +0000
Message-ID: <112831.rc582767425@nixpkgs.nixlore.dev>
In-Reply-To: <112831.patch.6f1f18bd6033@nixpkgs.nixlore.dev>
References: <112831@nixpkgs.nixlore.dev> <112831.patch.6f1f18bd6033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112831#discussion_r582767425
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/update-node-packages.yml b/.github/workflows/update-node-packages.yml
> @@ -0,0 +1,27 @@
> [...]
> +          committer: GitHub <noreply@github.com>
> +          author: ${{ github.actor }} <${{ github.actor }}@users.noreply.github.com>
> +          signoff: false
> +          branch: update-node-packages
> +          delete-branch: true
> +          title: 'WIP: Update nodePackages'
> +          body: |
> +            Automated weekly nodePackages update

Please add a link to the script that runs this automation in the commit message / the PR message.
