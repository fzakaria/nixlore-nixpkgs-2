From: "koralowiec" <koralowiec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-explore: init at 0.7.1
Date: Sun, 30 Jul 2023 19:12:04 +0000
Message-ID: <246227.rc1278605684@nixpkgs.nixlore.dev>
In-Reply-To: <246227.rc1278602609@nixpkgs.nixlore.dev>
References: <246227@nixpkgs.nixlore.dev> <246227.rc1278602609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246227#discussion_r1278605684
X-GitHub-Login: koralowiec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-explore/default.nix b/pkgs/applications/networking/cluster/kubectl-explore/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "keisku";
> +    repo = "kubectl-explore";
> +    rev = "v${version}";
> +    hash = "sha256-4WxvVsA05Mta7AcrGe26B+Up+x/gwdlCnb/PN9Ehu18=";
> +  };
> +
> +  vendorSha256 = "sha256-z/bPfY9UVqOnrA9jNUtM7jg53/URAMAJQAqH9D5KVPQ=";

Hello, I've just pushed code with the change

I'm not sure what's the benefit of `vendorHash` though. I only found the following sentence (in [the docs](https://nixos.wiki/wiki/Nix_Hash)): 

_An alternative – and supposedly preferred – way of specifying hashes are so-called "SRI hashes"._ 

Could you provide more context why it's the preferred way?
