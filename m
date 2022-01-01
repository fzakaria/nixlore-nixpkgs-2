From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.teleport: 7.3.0 -> 8.0.6
Date: Sat, 01 Jan 2022 18:43:02 +0000
Message-ID: <150964.rc777129437@nixpkgs.nixlore.dev>
In-Reply-To: <150964.rc777061456@nixpkgs.nixlore.dev>
References: <150964@nixpkgs.nixlore.dev> <150964.rc777061456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150964#discussion_r777129437
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/teleport/default.nix b/pkgs/applications/networking/cluster/terraform-providers/teleport/default.nix
> @@ -1,17 +1,19 @@
> [...]
>      repo = "teleport-plugins";
>      rev = "v${version}";
> -    sha256 = "19zn78nn64gc0nm7ycblzi4549a0asql07pfxvrphi6s9fjr5m3y";
> +    sha256 = "1rhvpbw4dga256dp2cr5f912d2j7rh8pd1v88dlgq3mmw8n5c7vy";
>    };
>    vendorSha256 = null;
>  
> +  nativeBuildInputs = [ teleport ];

Thanks, was not aware of `checkInputs`. I left the check phase enabled for now, might disable if it becomes more problematic in the future.
