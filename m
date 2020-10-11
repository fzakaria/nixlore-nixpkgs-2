From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadered: init at 1.4.1
Date: Sun, 11 Oct 2020 17:30:10 +0000
Message-ID: <100140.rc502943546@nixpkgs.nixlore.dev>
In-Reply-To: <100140.patch.acae9b0336b7@nixpkgs.nixlore.dev>
References: <100140@nixpkgs.nixlore.dev> <100140.patch.acae9b0336b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100140#discussion_r502943546
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/shadered/default.nix b/pkgs/development/tools/shadered/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    sha256 = "ivOd4NJgx5KWSDnXSBQLMrdvBuOm8NRzcb2S4lvOrms=";
> +  };
> +
> +  buildInputs = [
> +    pkg-config

`pkg-config` should go to `nativeBuildInputs`
