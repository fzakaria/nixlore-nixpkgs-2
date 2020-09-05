From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Support incoming mail
Date: Sat, 05 Sep 2020 14:29:35 +0000
Message-ID: <93424.rc483956112@nixpkgs.nixlore.dev>
In-Reply-To: <93424.patch.ae1dada42f5b@nixpkgs.nixlore.dev>
References: <93424@nixpkgs.nixlore.dev> <93424.patch.ae1dada42f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93424#discussion_r483956112
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.xml b/nixos/modules/services/misc/gitlab.xml
> @@ -97,6 +97,12 @@ services.gitlab = {
>     state folder.
>    </para>
> 
> +  <para>
> +    When <literal>icoming_mail.enabled</literal> is set to <literal>true</literal>
> +    in <link linkend="opt-services.gitlab.extraConfig">extraConfig</link> an additional
> +    service called <literal>gitlab-mailroom</literal> is enabled for fetching incoming mail.

How do I configure this service? Does it use whatever sendmail is configured? Is there a configuration example somewhere we could link to?
