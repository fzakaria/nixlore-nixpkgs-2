From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 11 Apr 2021 16:55:05 +0000
Message-ID: <119110.rc611216189@nixpkgs.nixlore.dev>
In-Reply-To: <119110.rc611190558@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.rc611190558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r611216189
X-GitHub-Login: mohe2015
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

https://github.com/Chocobozzz/PeerTube/blob/develop/support/systemd/peertube.service also contains an example with less options.
