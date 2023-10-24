From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInMkShell: init
Date: Tue, 24 Oct 2023 00:22:21 +0000
Message-ID: <256153.rc1369418671@nixpkgs.nixlore.dev>
In-Reply-To: <256153.rc1359841860@nixpkgs.nixlore.dev>
References: <256153@nixpkgs.nixlore.dev> <256153.rc1359841860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256153#discussion_r1369418671
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/runinmkshell.section.md b/doc/builders/special/runinmkshell.section.md
> @@ -0,0 +1,64 @@
> [...]
> + attrset of the arguments for `mkShell` or the list of the packages.
> +* `prelude`: Code to be pasted just before the script runs the command
> + passed with the arguments. It has access to the arguments using the
> + standard variables such as `$@`.
> +
> +## Function result {#sec-pkgs-runInMkShell-result}
> +
> +This function will always generate a executable script.

got it

![image](https://github.com/NixOS/nixpkgs/assets/15693688/fe25542b-5370-4f0e-a9d6-a34fb2a23fbe)
