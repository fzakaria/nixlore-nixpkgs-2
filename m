From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 16 Dec 2022 07:36:45 +0000
Message-ID: <205190.rc1050449382@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1049524466@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1049524466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1050449382
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -28,6 +28,7 @@
>  /lib/cli.nix                @edolstra @nbp @Profpatsch
>  /lib/debug.nix              @edolstra @nbp @Profpatsch
>  /lib/asserts.nix            @edolstra @nbp @Profpatsch
> +/lib/path.*                 @fricklerhandwerk

I'm pretty sure you're not: [the last match takes precedence](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners#example-of-a-codeowners-file). Without the change, you'd only be requested as reviewer for files in `/lib` which are not explicitly listed.
