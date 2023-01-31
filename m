From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-shelly-exporter: init at 1.0.0
Date: Tue, 31 Jan 2023 06:50:34 +0000
Message-ID: <213534.rc1091516712@nixpkgs.nixlore.dev>
In-Reply-To: <213534.rc1091195023@nixpkgs.nixlore.dev>
References: <213534@nixpkgs.nixlore.dev> <213534.rc1091195023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213534#discussion_r1091516712
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/shelly-exporter.nix b/pkgs/servers/monitoring/prometheus/shelly-exporter.nix
> @@ -0,0 +1,24 @@
> [...]
> +buildGoModule rec {
> +  pname = "shelly_exporter";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "aexel90";
> +    repo = pname;
> +    rev = "v" + version;

Thanks, just fixed it.
