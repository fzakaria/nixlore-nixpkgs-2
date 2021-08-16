From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-fastly-exporter: init at v6.1.0
Date: Mon, 16 Aug 2021 15:59:41 +0000
Message-ID: <133726.rc689663436@nixpkgs.nixlore.dev>
In-Reply-To: <133726.patch.2f669293bfb9@nixpkgs.nixlore.dev>
References: <133726@nixpkgs.nixlore.dev> <133726.patch.2f669293bfb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133726#discussion_r689663436
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/fastly-exporter.nix b/pkgs/servers/monitoring/prometheus/fastly-exporter.nix
> @@ -0,0 +1,22 @@
> [...]
> +buildGoModule rec {
> +  pname = "fastly-exporter";
> +  version = "v6.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "peterbourgon";
> +    repo = pname;
> +    rev = version;

```suggestion
    rev = "v${version}";
```
