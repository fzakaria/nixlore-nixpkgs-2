From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-sachet: init at 0.3.1
Date: Fri, 09 Jul 2021 12:39:46 +0000
Message-ID: <129753.rc666918065@nixpkgs.nixlore.dev>
In-Reply-To: <129753.patch.613ac8e2bd26@nixpkgs.nixlore.dev>
References: <129753@nixpkgs.nixlore.dev> <129753.patch.613ac8e2bd26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129753#discussion_r666918065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/sachet.nix b/pkgs/servers/monitoring/prometheus/sachet.nix
> @@ -0,0 +1,26 @@
> [...]
> +  prometheus-sachet = buildGoModule rec {
> +    pname = "sachet";
> +    version = "0.2.4";
> +
> +    src = fetchFromGitHub {
> +      owner = "messagebird";
> +      repo = "${pname}";
> +      rev = "${version}";

```suggestion
      repo = pname;
      rev = version;
```
