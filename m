From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbxfs: init at 1.0.58
Date: Sat, 22 Jan 2022 19:30:02 +0000
Message-ID: <155134.rc790177002@nixpkgs.nixlore.dev>
In-Reply-To: <155134.rc786563697@nixpkgs.nixlore.dev>
References: <155134@nixpkgs.nixlore.dev> <155134.rc786563697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155134#discussion_r790177002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dbxfs/default.nix b/pkgs/tools/filesystems/dbxfs/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    ];
> +  };
> +in
> +python3Packages.buildPythonApplication rec {
> +  pname = "dbxfs";
> +  version = "1.0.58";
> +
> +  src = builtins.fetchGit {

> Thanks, the error message is awful as is usually the case with everything in nix...

Then you didn't try eNtErPrISe software yet.

If you take a look at other packages then you should see that nothing else uses `builtins.fetchGit`.
