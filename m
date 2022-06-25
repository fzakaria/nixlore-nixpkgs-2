From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: update docs
Date: Sat, 25 Jun 2022 23:03:20 +0000
Message-ID: <178858.rc906733001@nixpkgs.nixlore.dev>
In-Reply-To: <178858.patch.899a37d1909b@nixpkgs.nixlore.dev>
References: <178858@nixpkgs.nixlore.dev> <178858.patch.899a37d1909b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178858#discussion_r906733001
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.xml b/nixos/modules/services/matrix/synapse.xml
> @@ -57,99 +62,95 @@ in {
> [...]
> +     and the federation port is 8448.
> +     Further reference can be found in the <link xlink:href="https://matrix-org.github.io/synapse/latest/delegate.html">docs
> +     about delegation</link>.
> +    </para>
> +   </callout>
> +   <callout arearefs='ex-matrix-synapse-well-known-client'>
> +    <para>
> +     This is usually needed for homeserver discovery (from e.g. another server).

The biggest deal here is to enable logging in with matrix ids. it's used by clients, not by other servers
