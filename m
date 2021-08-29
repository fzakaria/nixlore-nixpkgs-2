From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nhentai: init -> 0.4.16
Date: Sun, 29 Aug 2021 11:12:13 +0000
Message-ID: <136091.rc697998431@nixpkgs.nixlore.dev>
In-Reply-To: <136091.patch.2b9215487882@nixpkgs.nixlore.dev>
References: <136091@nixpkgs.nixlore.dev> <136091.patch.2b9215487882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136091#discussion_r697998431
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nhentai/default.nix b/pkgs/applications/misc/nhentai/default.nix
> @@ -0,0 +1,24 @@
> +{lib, python3Packages}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "nhentai";
> +  version = "0.4.16";
> +  src = pythonPackages.fetchPypi {

```suggestion
  src = python3Packages.fetchPypi {
```
