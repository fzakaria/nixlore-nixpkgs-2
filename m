From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-scheduler: init at 2.0.1
Date: Mon, 10 Oct 2022 22:11:29 +0000
Message-ID: <195082.rc991671062@nixpkgs.nixlore.dev>
In-Reply-To: <195082.rc991634031@nixpkgs.nixlore.dev>
References: <195082@nixpkgs.nixlore.dev> <195082.rc991634031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195082#discussion_r991671062
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/system76-scheduler.nix b/nixos/modules/services/desktops/system76-scheduler.nix
> @@ -0,0 +1,102 @@
> [...]
> +    {
> +      services.system76-scheduler = {
> +        exceptions = default.exceptions;
> +        assignments = default.assignments;
> +      };
> +    }
> +
> +    # add some obvious assignments and exceptions that are lacking

Yes, definitely.
