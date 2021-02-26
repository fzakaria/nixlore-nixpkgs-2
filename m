From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 26 Feb 2021 09:48:36 +0000
Message-ID: <112477.rc583513610@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc582782900@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc582782900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r583513610
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -56,11 +56,117 @@ Mix functions similarly to Rebar3, except we use `buildMix` instead of `buildReb
> [...]
> +      StartLimitBurst = 3;
> +      StartLimitInterval = 10;
> +      environment = {
> +        # RELEASE_TMP is used to write the state of the
> +        # VM configuration when the system is running
> +        # it needs to be a writable directory
> +        # if you don't set it, it will default to /tmp
> +        RELEASE_TMP = working_directory;

Oh yes, sorry I missed the comment... Never mind then!
