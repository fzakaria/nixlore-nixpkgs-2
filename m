From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.datadog_trace: init at 0.70.0
Date: Tue, 01 Mar 2022 15:56:26 +0000
Message-ID: <162376.rc816905526@nixpkgs.nixlore.dev>
In-Reply-To: <162376.patch.72c95f2878c5@nixpkgs.nixlore.dev>
References: <162376@nixpkgs.nixlore.dev> <162376.patch.72c95f2878c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162376#discussion_r816905526
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "sha256-AYRBzE0Detg/IHXYutZUfPRMtfthxdkSjqD0M+VcTpY=";
> +  };
> +
> +  buildInputs = [ curl pcre2 ];
> +
> +  meta = with lib; {
> +    description = "Datadog Tracing PHP Client";
> +    license = licenses.apsl20;

Minor nits: could you please sort meta attributes alphabetically?
