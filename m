From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.5.6 -> 2.7.3
Date: Fri, 27 May 2022 19:15:54 +0000
Message-ID: <174771.rc883919016@nixpkgs.nixlore.dev>
In-Reply-To: <174771.rc883814218@nixpkgs.nixlore.dev>
References: <174771@nixpkgs.nixlore.dev> <174771.rc883814218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174771#discussion_r883919016
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -29,13 +29,13 @@ let
>  in
>  with py.pkgs; buildPythonApplication rec {
>    pname = "awscli2";
> -  version = "2.5.6"; # N.B: if you change this, check if overrides are still up-to-date
> +  version = "2.7.3"; # N.B: if you change this, check if overrides are still up-to-date

Yes, and per https://github.com/aws/aws-cli/blob/v2/setup.cfg#L30 they are still required.
