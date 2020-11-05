From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: wrapAppsHook: unify wrapper generation Gapps/Python/Qt/...
Date: Thu, 05 Nov 2020 17:55:59 +0000
Message-ID: <102949.rc518249085@nixpkgs.nixlore.dev>
In-Reply-To: <102949.patch.63395d4d63d6@nixpkgs.nixlore.dev>
References: <102949@nixpkgs.nixlore.dev> <102949.patch.63395d4d63d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102949#discussion_r518249085
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-patch-executables-hook.sh b/pkgs/development/interpreters/python/hooks/python-patch-executables-hook.sh
> @@ -0,0 +1,11 @@
> +# # Patch Python executables

`wrapPython` does both patching and wrapping. Ideally that is split into two.
