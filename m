From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow_2: 2.3.2 -> 2.4.0
Date: Sun, 10 Jan 2021 11:13:35 +0000
Message-ID: <108923.rc554551480@nixpkgs.nixlore.dev>
In-Reply-To: <108923.rc554539597@nixpkgs.nixlore.dev>
References: <108923@nixpkgs.nixlore.dev> <108923.rc554539597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108923#discussion_r554551480
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gviz-api/default.nix b/pkgs/development/python-modules/gviz-api/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    six
> +  ];
> +
> +  meta = with lib; {
> +    description = "This project is a helper python library for providers who want to implement a data source for visualizations built on the Google Visualization API.";

Done.
