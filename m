From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade pudb
Date: Tue, 20 Jul 2021 20:36:19 +0000
Message-ID: <130842.rc673474133@nixpkgs.nixlore.dev>
In-Reply-To: <130842.patch.986a16c6c077@nixpkgs.nixlore.dev>
References: <130842@nixpkgs.nixlore.dev> <130842.patch.986a16c6c077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130842#discussion_r673474133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pudb/default.nix b/pkgs/development/python-modules/pudb/default.nix
> @@ -3,27 +3,30 @@
> [...]
> -    sha256 = "2ef23d3371439f13fffbe7f8b9fc180a19d4183dc9cab204d878d7c7766464bf";
> +    sha256 = "sha256-MJ7oK0Wg/8oLxMf1If0+NXWJx2TzOb353Ku3rUBpLW4=";
>    };
>  
> -  propagatedBuildInputs = [ pygments urwid ];
> +  propagatedBuildInputs = [ pygments urwid urwid-readline jedi ];
>  
>    # Tests fail on python 3 due to writes to the read-only home directory

Is this fixed?
