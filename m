From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Ansible 2.10
Date: Fri, 14 May 2021 00:56:35 +0000
Message-ID: <122670.rc632190569@nixpkgs.nixlore.dev>
In-Reply-To: <122670.rc632145431@nixpkgs.nixlore.dev>
References: <122670@nixpkgs.nixlore.dev> <122670.rc632145431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122670#discussion_r632190569
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible/collections.nix b/pkgs/development/python-modules/ansible/collections.nix
> @@ -0,0 +1,77 @@
> [...]
> +  dontStrip = true;
> +
> +  # difficult to test
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Radically simple IT automation";
> +    homepage = "Radically simple IT automation";

Copy/paste is hard. I hope we as a people will conquer this technique some day.
