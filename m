From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fail2ban: add manpages to output
Date: Sat, 04 Feb 2023 11:47:50 +0000
Message-ID: <210300.rc1096526458@nixpkgs.nixlore.dev>
In-Reply-To: <210300.patch.bf22adffaba1@nixpkgs.nixlore.dev>
References: <210300@nixpkgs.nixlore.dev> <210300.patch.bf22adffaba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210300#discussion_r1096526458
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fail2ban/default.nix b/pkgs/tools/security/fail2ban/default.nix
> @@ -71,6 +76,8 @@ python3.pkgs.buildPythonApplication rec {
>      ''
>        # see https://github.com/NixOS/nixpkgs/issues/4968
>        rm -r "${sitePackages}/etc"
> +
> +      installManPage man/fail2ban.1 man/jail.conf.5 man/fail2ban-{client,server,regex,python,testcases}.1

```suggestion
      installManPage man/*.?
```

How about just including all single character extension files.
