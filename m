From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove unzip where not needed
Date: Tue, 11 May 2021 15:22:31 +0000
Message-ID: <122580.rc630278629@nixpkgs.nixlore.dev>
In-Reply-To: <122580.patch.8a15d14cef7e@nixpkgs.nixlore.dev>
References: <122580@nixpkgs.nixlore.dev> <122580.patch.8a15d14cef7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122580#discussion_r630278629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/torchat/default.nix b/pkgs/applications/networking/instant-messengers/torchat/default.nix
> @@ -1,12 +1,14 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/prof7bit/TorChat/archive/${version}.tar.gz";
> -    sha256 = "0rb4lvv40pz6ab5kxq40ycvh7kh1yxn7swzgv2ff2nbhi62xnzp0";
> +  src = fetchFromGitHub {
> +    owner = "prof7bit";
> +    repo = "TorChat";
> +    rev = version;
> +    sha256 = "2LHG9qxZDo5rV6wsputdRo2Y1aHs+irMwt1ucFnXQE0=";

and that.
