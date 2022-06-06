From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenLDAP regression, ppolicy overlay missing in 22.05
Date: Mon, 06 Jun 2022 17:47:24 +0000
Message-ID: <176578.c1147716431@nixpkgs.nixlore.dev>
In-Reply-To: <176578@nixpkgs.nixlore.dev>
References: <176578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176578#issuecomment-1147716431
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The overlay was removed in 2.5:
> In OpenLDAP 2.4 the slapo-ppolicy(5) overlay relied on a separate schema file to be included for it to function. This schema is now implemented internally in the slapo-ppolicy module. When upgrading slapd.conf(5) deployments the include statement for the schema must be removed.
[source](https://www.openldap.org/doc/admin25/appendix-upgrading.html)
