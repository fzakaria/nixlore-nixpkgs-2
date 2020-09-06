From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Support incoming mail
Date: Sun, 06 Sep 2020 07:37:25 +0000
Message-ID: <93424.rc484034984@nixpkgs.nixlore.dev>
In-Reply-To: <93424.rc483956112@nixpkgs.nixlore.dev>
References: <93424@nixpkgs.nixlore.dev> <93424.rc483956112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93424#discussion_r484034984
X-GitHub-Login: dasJ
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

I don't think we want to [copy the upstream manual](https://docs.gitlab.com/ee/administration/incoming_email.html) here and I don't feel like their links are stable at all (like their repo layouts). Also, sendmail has nothing to do with it, since this is about receiving mail and not sending it ;)
