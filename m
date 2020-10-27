From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zalgo: init at unstable-2020-08-26
Date: Tue, 27 Oct 2020 16:51:48 +0000
Message-ID: <101428.rc512860317@nixpkgs.nixlore.dev>
In-Reply-To: <101428.patch.383bd9f62f56@nixpkgs.nixlore.dev>
References: <101428@nixpkgs.nixlore.dev> <101428.patch.383bd9f62f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101428#discussion_r512860317
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zalgo/default.nix b/pkgs/tools/misc/zalgo/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "lunasorcery";
> +    repo = "zalgo";
> +    rev = version;
> +    sha256 = "00q56yvfcj2f89wllrckvizihivqmd6l77nihb52ffqd99rdd24w";
> +  };
> +
> +  installPhase = ''
> +    install -Dt $out/bin zalgo

```suggestion
    install -Dm755 zalgo -t $out/bin
```
