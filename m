From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicost: init at 1.1.15
Date: Wed, 03 May 2023 22:03:31 +0000
Message-ID: <165666.rc1184336412@nixpkgs.nixlore.dev>
In-Reply-To: <165666.rc846830083@nixpkgs.nixlore.dev>
References: <165666@nixpkgs.nixlore.dev> <165666.rc846830083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165666#discussion_r1184336412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicost/default.nix b/pkgs/applications/science/electronics/kicost/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    XlsxWriter
> +    tqdm
> +    requests
> +    validators
> +    wxPython_4_1
> +    colorama
> +  ];
> +

> Although test artifacts are missing in the source distribution (which would cause failure at a later stage), `dummy_web_server.py` is present at this location; so I suppose this error is caused by Nix build isolation. Any hints on how to work around this issue?

looks like the shebang could be hardcoded to an absolute path and needs a call with patchShebang
