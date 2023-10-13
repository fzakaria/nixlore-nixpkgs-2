From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Fri, 13 Oct 2023 11:22:44 +0000
Message-ID: <260006.rc1358131873@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1358089622@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1358089622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1358131873
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,885 +1,659 @@
> [...]
> +        "time"
> +        "uptime"
> +        "version"
> +
> +        # admin interfaces
> +        "admin_adhoc"
> +        "http_files"
> +        "proxy65"

I was trying to maintain compatibility with the old module as much as possible and I'm pretty sure I nailed it. I would like a separate PR to make these types of changes.

I noticed the `xmppComplianceSuite` references a XEP that is several years old, and the upload module we use has better alternatives too.

Let's mark this all as future work.
