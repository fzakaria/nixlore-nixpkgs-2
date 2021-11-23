From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add flutter support to nixpkgs
Date: Tue, 23 Nov 2021 11:40:30 +0000
Message-ID: <147107.rc755041727@nixpkgs.nixlore.dev>
In-Reply-To: <147107.rc755037954@nixpkgs.nixlore.dev>
References: <147107@nixpkgs.nixlore.dev> <147107.rc755037954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147107#discussion_r755041727
X-GitHub-Login: mkg20001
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

it's specifically for testing, just until I get something else working, then I'll throw it out
