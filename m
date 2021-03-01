From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feature/add ring doorbell
Date: Mon, 01 Mar 2021 18:53:27 +0000
Message-ID: <114181.rc584967784@nixpkgs.nixlore.dev>
In-Reply-To: <114181.rc581482631@nixpkgs.nixlore.dev>
References: <114181@nixpkgs.nixlore.dev> <114181.rc581482631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114181#discussion_r584967784
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ring_doorbell/default.nix b/pkgs/development/python-modules/ring_doorbell/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, requests
> +, requests-mock
> +, requests_oauthlib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ring_doorbell";
> +  version = "0.6.2";

I see, I'm not familiar with how this works so thanks for taking the time to explain!  I've made the suggested changes.
