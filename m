From: "ngiger" <ngiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Convert Eclipse from Docbook to CommonMark
Date: Thu, 10 Dec 2020 11:38:23 +0000
Message-ID: <106532.rc540098690@nixpkgs.nixlore.dev>
In-Reply-To: <106532.rc540059408@nixpkgs.nixlore.dev>
References: <106532@nixpkgs.nixlore.dev> <106532.rc540059408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106532#discussion_r540098690
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/eclipse.section.md b/doc/builders/packages/eclipse.section.md
> @@ -0,0 +1,101 @@
> [...]
> +`{ eclipse, plugins ? [], jvmArgs ? [] }` where `eclipse` is a one of
> +the Eclipse packages described above, `plugins` is a list of plugin
> +derivations, and `jvmArgs` is a list of arguments given to the JVM
> +running the Eclipse. For example, say you wish to install the latest
> +Eclipse Platform with the popular Eclipse Color Theme plugin and also
> +allow Eclipse to use more RAM. You could then add
> +
> +```ShellSession

Sorry. I am no markdown specialist.

Should I replace ShellSession by nix?
