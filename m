From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 03 Apr 2021 00:22:04 +0000
Message-ID: <112477.rc606528373@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc606371685@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc606371685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r606528373
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -79,6 +217,71 @@ mkShell {
> [...]
> +
> +    # phoenix related env vars
> +    export POOL_SIZE=15
> +    export DB_URL="postgresql://postgres:postgres@localhost:5432/db"
> +    export PORT=4000
> +    export MIX_ENV=dev
> +    # add your project env vars here
> +    export API_KEY="your_api_key"

Yes, I've just added it as an example. The idea was just to add an env_var example.
I'll replace with ENV_VAR="your_env_var"
