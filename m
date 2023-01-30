From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] concord: init at 2.2.0
Date: Mon, 30 Jan 2023 16:41:15 +0000
Message-ID: <213598.rc1090875476@nixpkgs.nixlore.dev>
In-Reply-To: <213598.rc1090823020@nixpkgs.nixlore.dev>
References: <213598@nixpkgs.nixlore.dev> <213598.rc1090823020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213598#discussion_r1090875476
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/concord/default.nix b/pkgs/development/libraries/concord/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  buildInputs = [
> +    curl
> +  ];
> +
> +  installFlags = [
> +  	"PREFIX=${"out"}"

Then it was the default for configuration. Which is not done here. Okay. Will resolve.
