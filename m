From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 15.3.3 -> 15.4.0
Date: Thu, 22 Sep 2022 14:20:13 +0000
Message-ID: <192423.rc977720252@nixpkgs.nixlore.dev>
In-Reply-To: <192423.patch.4e1ac07bd937@nixpkgs.nixlore.dev>
References: <192423@nixpkgs.nixlore.dev> <192423.patch.4e1ac07bd937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192423#discussion_r977720252
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/update.py b/pkgs/applications/version-management/gitlab/update.py
> @@ -17,7 +17,20 @@
> [...]
> +    'omniauth-google-oauth2',
> +    'omniauth_crowd',
> +    'omniauth-salesforce',
> +    'mail-smtp_pool',
> +    'microsoft_graph_mailer',
> +    'ipynbdiff',
> +    'error_tracking_open_api',
> +]

Was this done by an automated formatter? (I'll probably make a PR to reformat it with black honestly, so just curious.)
