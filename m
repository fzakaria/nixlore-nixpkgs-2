From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-agent: 0.30.2 -> 0.32.1, remove obsolete test fix; nixos/grafana-agent: use `lib.getExe`
Date: Thu, 13 Apr 2023 08:37:36 +0000
Message-ID: <225973.rc1165197652@nixpkgs.nixlore.dev>
In-Reply-To: <225973.patch.7275cfa79b37@nixpkgs.nixlore.dev>
References: <225973@nixpkgs.nixlore.dev> <225973.patch.7275cfa79b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225973#discussion_r1165197652
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana-agent/default.nix b/pkgs/servers/monitoring/grafana-agent/default.nix
> @@ -2,16 +2,16 @@
> [...]
>      owner = "grafana";
>      repo = "agent";
> -    sha256 = "sha256-yexCK4GBA997CShtuQQTs1GBsXoknUnWWO0Uotb9EG8=";
> +    sha256 = "sha256-t5rQSNLpX0ktK4mKgX6OhNLkANQ1LbFEjmQo/r7UHOM=";
>    };
>  
> -  vendorHash = "sha256-Cl3oygH1RPF+ZdJvkDmr7eyU5daxaZwNE8pQOHK/qP4=";
> +  vendorHash = "sha256-TfXVnTM2rG7cvUV5fqD+tglg16scFvwpt0/D92Xvjtg=";

```suggestion
  vendorHash = "sha256-5beHG1mZkNcDhccleqTlMA+uiV5d6SSh2QWiL4g3O28=";
  proxyVendor = true; # darwin/linux hash mismatch

```
https://github.com/NixOS/nixpkgs/blob/fc861d3e06657c4a43c958333f8aaa812b359649/doc/languages-frameworks/go.section.md?plain=1#L22
