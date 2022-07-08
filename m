From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulip-term: 0.6.0 -> 0.7.0
Date: Fri, 08 Jul 2022 20:38:28 +0000
Message-ID: <180708.rc917124761@nixpkgs.nixlore.dev>
In-Reply-To: <180708.patch.87c608563829@nixpkgs.nixlore.dev>
References: <180708@nixpkgs.nixlore.dev> <180708.patch.87c608563829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180708#discussion_r917124761
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zulip-term/default.nix b/pkgs/applications/networking/instant-messengers/zulip-term/default.nix
> @@ -31,6 +31,8 @@ python3.pkgs.buildPythonApplication rec {
>      python-dateutil
>      pytz
>      tzlocal
> +    pygments
> +    pyperclip

Please order alphabetically.
