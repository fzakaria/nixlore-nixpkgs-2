From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mackerel-agent: init at 0.69.3
Date: Sun, 30 Aug 2020 18:00:30 +0000
Message-ID: <96679.rc479798319@nixpkgs.nixlore.dev>
In-Reply-To: <96679.patch.2c99a203c7b7@nixpkgs.nixlore.dev>
References: <96679@nixpkgs.nixlore.dev> <96679.patch.2c99a203c7b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96679#discussion_r479798319
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/mackerel-agent/default.nix b/pkgs/servers/monitoring/mackerel-agent/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +buildGoModule rec {
> +  pname = "mackerel-agent";
> +  version = "0.68.2";
> +
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "mackerelio";
> +    repo = pname;

usually ordering, nit
```suggestion
    owner = "mackerelio";
    repo = pname;
    rev = "v${version}";
```
