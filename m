From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-cloud-sdk: 362.0.0 -> 365.0.0 and add update script
Date: Wed, 24 Nov 2021 22:49:44 +0000
Message-ID: <145346.rc756465631@nixpkgs.nixlore.dev>
In-Reply-To: <145346.rc747475208@nixpkgs.nixlore.dev>
References: <145346@nixpkgs.nixlore.dev> <145346.rc747475208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145346#discussion_r756465631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/update.sh b/pkgs/tools/admin/google-cloud-sdk/update.sh
> @@ -0,0 +1,46 @@
> +#!/usr/bin/env bash
> +
> +BASE_URL="https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk"
> +
> +# Version of Google Cloud SDK from
> +# https://cloud.google.com/sdk/docs/release-notes
> +VERSION="364.0.0"

Yeah, I thought we can somehow easily get it but oh well...
