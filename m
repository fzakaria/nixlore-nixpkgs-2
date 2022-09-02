From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.prometheus.exporters.ipmi: new module along with underlying ipmi_exporter package
Date: Fri, 02 Sep 2022 19:55:47 +0000
Message-ID: <188754.rc961967752@nixpkgs.nixlore.dev>
In-Reply-To: <188754.patch.ca1690c2edff@nixpkgs.nixlore.dev>
References: <188754@nixpkgs.nixlore.dev> <188754.patch.ca1690c2edff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188754#discussion_r961967752
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/ipmi-exporter.nix b/pkgs/servers/monitoring/prometheus/ipmi-exporter.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "1.6.1";
> +  rev = "v${version}";
> +
> +  src = fetchFromGitHub {
> +    inherit rev;
> +    owner = "prometheus-community";
> +    repo = "ipmi_exporter";
> +    sha256 = "sha256-hifG1lpFUVLoy7Ol3N6h+s+hZjnQxja5svpY4lFFsxw=";

```suggestion
    owner = "prometheus-community";
    repo = "ipmi_exporter";
    rev = "v${version}";
    hash = "sha256-hifG1lpFUVLoy7Ol3N6h+s+hZjnQxja5svpY4lFFsxw=";
```
