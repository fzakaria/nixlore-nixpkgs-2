From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: update docs
Date: Sat, 25 Jun 2022 23:05:20 +0000
Message-ID: <178858.rc906733114@nixpkgs.nixlore.dev>
In-Reply-To: <178858.patch.899a37d1909b@nixpkgs.nixlore.dev>
References: <178858@nixpkgs.nixlore.dev> <178858.patch.899a37d1909b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178858#discussion_r906733114
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.xml b/nixos/modules/services/matrix/synapse.xml
> @@ -57,99 +62,95 @@ in {
> [...]
> +     Further reference can be found in the <link xlink:href="https://spec.matrix.org/latest/client-server-api/#getwell-knownmatrixclient">upstream docs</link>
> +    </para>
> +   </callout>
> +   <callout arearefs='ex-matrix-synapse-rev-default'>
> +    <para>
> +     It's also possible to do a redirect here or something else, this vhost is not
> +     needed for Matrix. It's recommended though to <emphasis>not put</emphasis> element
> +     here, see also the <link linkend='ex-matrix-synapse-rev-default'>section about Element</link>.

Maybe add that this is for security reasons, CORS headers require different domains for proper protection
