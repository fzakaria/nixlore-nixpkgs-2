From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Expose more config.php options via Nix module
Date: Wed, 11 May 2022 20:03:41 +0000
Message-ID: <171220.rc870701169@nixpkgs.nixlore.dev>
In-Reply-To: <171220.rc870564592@nixpkgs.nixlore.dev>
References: <171220@nixpkgs.nixlore.dev> <171220.rc870564592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171220#discussion_r870701169
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -374,6 +381,222 @@ in {
> [...]
> +          example = "smtp";
> +          description = ''
> +            ${uiClashWarning}
> +
> +            The mail server mode.
> +
> +            Further details about this setting can be found in the
> +            <link xlink:href="${mailUpstreamManualUrl}">upstream documentation</link>.

I actually wanted to refactor this "Further details about this setting" paragraph from every option description that has it, but I thought it would be out of scope for this PR.  Are you OK with leaving this as is in this changeset if I followup with another PR?
