From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giada: 0.16.4 -> unstable-2021-09-24
Date: Tue, 05 Oct 2021 17:11:53 +0000
Message-ID: <140628.rc722446217@nixpkgs.nixlore.dev>
In-Reply-To: <140628.patch.e1aed21464ca@nixpkgs.nixlore.dev>
References: <140628@nixpkgs.nixlore.dev> <140628.patch.e1aed21464ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140628#discussion_r722446217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/giada/default.nix b/pkgs/applications/audio/giada/default.nix
> @@ -14,26 +16,38 @@
> [...]
>      owner = "monocasual";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "0qyx0bvivlvly0vj5nnnbiks22xh13sqlw4mfgplq2lbbpgisigp";
> +    # Using https://github.com/monocasual/giada/pull/509 till a new release is done.
> +    rev = "f117a8b8eef08d904ef1ab22c45f0e1fad6b8a56";
> +    sha256 = "01hb981lrsyk870zs8xph5fm0z7bbffpkxgw04hq487r804mkx9j";
> +    fetchSubmodules = true;

Is nlohmann/json devendored?
