From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add flutter support to nixpkgs
Date: Tue, 23 Nov 2021 11:35:20 +0000
Message-ID: <147107.rc755037954@nixpkgs.nixlore.dev>
In-Reply-To: <147107.r813542084@nixpkgs.nixlore.dev>
References: <147107@nixpkgs.nixlore.dev> <147107.r813542084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147107#discussion_r755037954
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/fluttertest.nix b/fluttertest.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "la+D8ifDQKJFYDuHZas1mjSqaZgz+jqKag7xhDIk2CM=";
> +    fetchSubmodules = false;
> +  };
> +
> +  sourceRoot = "source/packages/ubuntu_desktop_installer";
> +}
> +
> +) {}

This file should also not be included!
