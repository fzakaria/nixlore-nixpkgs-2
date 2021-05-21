From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.elementpath: 2.2.1 -> 2.2.2
Date: Fri, 21 May 2021 19:31:27 +0000
Message-ID: <123862.rc637176607@nixpkgs.nixlore.dev>
In-Reply-To: <123862.patch.3ad3f381c9b0@nixpkgs.nixlore.dev>
References: <123862@nixpkgs.nixlore.dev> <123862.patch.3ad3f381c9b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123862#discussion_r637176607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xmlschema/default.nix b/pkgs/development/python-modules/xmlschema/default.nix
> @@ -5,14 +5,14 @@
> [...]
>      owner = "sissaschool";
>      repo = "xmlschema";
>      rev = "v${version}";
> -    sha256 = "0pv8zdz03wjnjwrgjr5pc3q69h7zh51h0iwgwxwl65qi1r6ydk54";
> +    sha256 = "sha256-GL2PlHxKDSEsZwHPBAy+tjBSbKyvlbXUWwXakKPmzSs=";
>    };
>  
>    propagatedBuildInputs = [ elementpath ];

Please remove the postPatch.
