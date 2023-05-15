From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Mon, 15 May 2023 09:47:21 +0000
Message-ID: <231940.rc1193598606@nixpkgs.nixlore.dev>
In-Reply-To: <231940.patch.4f51d81b0aa4@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev> <231940.patch.4f51d81b0aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1193598606
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -189,6 +189,13 @@ The following attributes can be passed in [`config`](#chap-packageconfig).
>  <include xmlns="http://www.w3.org/2001/XInclude" href="../doc-support/result/config-options.docbook.xml"/>
>  ```
>  
> +## Calling Nixpkgs from the Module System {#sec-invoke-nixpkgs-by-module}
> +
> +For [module system](#module-system) application authors, Nixpkgs provides a reusable module for the purpose of invoking Nixpkgs. Most users should not have to be aware of this. The documentation for its options is meant to be re-exposed in the application's documentation and is therefore not repeated here.

By "module system application" you mean things like Home Manager? I'm not sure what you mean here.
