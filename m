From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Tue, 11 May 2021 00:18:35 +0000
Message-ID: <122374.rc629762739@nixpkgs.nixlore.dev>
In-Reply-To: <122374.patch.980e1aa2a1fe@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.patch.980e1aa2a1fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r629762739
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-bootstrap b/pkgs/development/beam-modules/mix-bootstrap
> @@ -0,0 +1,110 @@
> [...]
> +
> +main(Args) ->
> +    {ok, RequiredData} = gather_required_data_from_the_environment(Args),
> +    ok = bootstrap_libs(RequiredData).
> +
> +%% @doc
> +%% This takes an app name in the standard OTP <name>-<version> format
> +%% and returns just the app name. Why? Because rebar doesn't

this rebar reference makes me think this script is the result of some copy pasta. Just a thought
