From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rain: init at 1.2.0
Date: Fri, 22 Jul 2022 00:10:31 +0000
Message-ID: <182351.rc927190570@nixpkgs.nixlore.dev>
In-Reply-To: <182351.rc927124481@nixpkgs.nixlore.dev>
References: <182351@nixpkgs.nixlore.dev> <182351.rc927124481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182351#discussion_r927190570
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rain/default.nix b/pkgs/development/tools/rain/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-6YKZy6sdy1Yi2cDaLMA54GBTZ9uPhYi5Cq5QqCGbD5k=";
> +  };
> +
> +  vendorSha256 = "sha256-e3R8+xarofbx3Ky6JIfDbysTQETCUaQj/QmzAiU7fZk=";
> +
> +  subPackages = [ "./cmd/rain" ];

Fixed.
