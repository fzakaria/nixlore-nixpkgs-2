From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Thu, 15 Apr 2021 04:34:36 +0000
Message-ID: <113244.rc613749390@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc610587683@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc610587683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r613749390
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/sourcehut.xml b/nixos/modules/services/misc/sourcehut/sourcehut.xml
> @@ -0,0 +1,114 @@
> [...]
> +        "sr.ht".environment = "production";
> +        global-domain = "${fqdn}";
> +        origin = "https://${fqdn}";
> +        # Produce keys with srht-keygen.
> +        secret-key= "SECRET";
> +        network-key = "SECRET";
> +        service-key = "SECRET";
> +        private-key= "SECRET";

thanks, the `secret-key` was a mistake/change.

I'm not seeing the "not of type" error.
