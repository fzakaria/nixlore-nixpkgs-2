From: "nechtarg" <nechtarg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] migra: init at 3.0.1647431138
Date: Sun, 10 Sep 2023 15:40:33 +0000
Message-ID: <253004.rc1320790984@nixpkgs.nixlore.dev>
In-Reply-To: <253004.r1618846395@nixpkgs.nixlore.dev>
References: <253004@nixpkgs.nixlore.dev> <253004.r1618846395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253004#discussion_r1320790984
X-GitHub-Login: nechtarg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/migra/default.nix b/pkgs/tools/misc/migra/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +    propagatedBuildInputs = [
> +      python3.pkgs.schemainspect
> +      python3.pkgs.six
> +      python3.pkgs.sqlbag
> +    ];
> +
> +    # FIXME(@Soispha): The test don't work without an extensive

I've checked the pypi output and the test aren't packed here either. 
I'm relatively sure, that the test aren't packaged for a reason, and I'd suggest just going along with it
