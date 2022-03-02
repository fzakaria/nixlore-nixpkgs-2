From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-pve-exporter: init at 2.2.2
Date: Wed, 02 Mar 2022 16:45:20 +0000
Message-ID: <159986.rc817889100@nixpkgs.nixlore.dev>
In-Reply-To: <159986.patch.3fa7cc7ac697@nixpkgs.nixlore.dev>
References: <159986@nixpkgs.nixlore.dev> <159986.patch.3fa7cc7ac697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159986#discussion_r817889100
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/pve-exporter.nix b/pkgs/servers/monitoring/prometheus/pve-exporter.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "2.2.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0vvsiw8nj8zkx6v42f260xbsdd92l0ac4vwpm7w38j3qwvanar7k";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  propagatedBuildInputs = with python3.pkgs; [
```
