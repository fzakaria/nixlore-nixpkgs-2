From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Mon, 11 Jan 2021 16:07:27 +0000
Message-ID: <108739.rc555161401@nixpkgs.nixlore.dev>
In-Reply-To: <108739.rc553719695@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev> <108739.rc553719695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#discussion_r555161401
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -88,51 +69,90 @@ in {
>        example = "/bin/redshift-gtk";

Add an assertion that checks if the executable actually exists. This should fix most issues.
