From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 15.3.3 -> 15.4.0
Date: Thu, 22 Sep 2022 15:21:26 +0000
Message-ID: <192423.rc977792170@nixpkgs.nixlore.dev>
In-Reply-To: <192423.rc977720252@nixpkgs.nixlore.dev>
References: <192423@nixpkgs.nixlore.dev> <192423.rc977720252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192423#discussion_r977792170
X-GitHub-Login: yayayayaka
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

I reformatted this line by myself because it was starting to become really long. I have now reformatted that part to match black's coding style.
