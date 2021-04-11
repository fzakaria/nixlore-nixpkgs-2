From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 11 Apr 2021 17:50:47 +0000
Message-ID: <119110.rc611223237@nixpkgs.nixlore.dev>
In-Reply-To: <119110.rc611190558@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.rc611190558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r611223237
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,357 @@
> [...]
> +    RestrictNamespaces = true;
> +    LockPersonality = true;
> +    RestrictRealtime = true;
> +    RestrictSUIDSGID = true;
> +    PrivateMounts = true;
> +    # System Call Filtering
> +    SystemCallArchitectures = "native";
> +  };

Checked on a test virtual machine. I did not notice any errors in my work.
