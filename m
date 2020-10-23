From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Fri, 23 Oct 2020 07:52:17 +0000
Message-ID: <100660.rc510700413@nixpkgs.nixlore.dev>
In-Reply-To: <100660.rc510157878@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.rc510157878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r510700413
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,351 @@
> [...]
> +
> +### CLASSPATH
> +
> +We will read the Maven repository and flatten it to a single list. This list will then be concatenated with the _CLASSPATH_ separator to create the full classpath.
> +
> +We make sure to provide this classpath to the _makeWrapper_.
> +
> +> readTree may be soon availble in nixpkgs via https://github.com/NixOS/nixpkgs/pull/101096

@fzakaria I'm unresolving this, as in general the document is missing the distinction between "What `shell.nix` writers need", and "What Nixpkgs' contributors need".
