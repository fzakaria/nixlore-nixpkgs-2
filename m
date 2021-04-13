From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Tue, 13 Apr 2021 13:16:44 +0000
Message-ID: <119110.rc612436707@nixpkgs.nixlore.dev>
In-Reply-To: <119110.rc611190558@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.rc611190558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r612436707
X-GitHub-Login: stevenroose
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

Any reason to set more options than the recommended ones by the peertube project?
