From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/keycloak: Init
Date: Sat, 17 Oct 2020 21:17:51 +0000
Message-ID: <99906.c711081616@nixpkgs.nixlore.dev>
In-Reply-To: <99906@nixpkgs.nixlore.dev>
References: <99906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99906#issuecomment-711081616
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ###### Motivation for this change
> 
> Add a module for [Keycloak](https://www.keycloak.org/), an open source identity and access management server.
> 
> I just found out about #91734 - my intention was not to step on your toes, @ngerstle; I started work on this module in early 2019 and have had it deployed at work since then, but just now had time to update and polish it for upstreaming.
> 
> The module features explicit configuration options for common settings put into the `standalone.xml` configuration file (address, port, tls, etc) and allows for arbitrary settings through an `extraConfig` option. The settings are applied on top of the shipped default configuration via the jboss-cli.
> 
> Fixes #87673.


No worries, @talyz - this is far beyond what I was slowly working on!
