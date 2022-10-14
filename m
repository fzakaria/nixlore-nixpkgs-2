From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dendrite: 0.9.3 -> 0.9.4
Date: Fri, 14 Oct 2022 15:37:53 +0000
Message-ID: <187519.rc995893786@nixpkgs.nixlore.dev>
In-Reply-To: <187519.rc950587733@nixpkgs.nixlore.dev>
References: <187519@nixpkgs.nixlore.dev> <187519.rc950587733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187519#discussion_r995893786
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dendrite/default.nix b/pkgs/servers/dendrite/default.nix
> @@ -3,17 +3,20 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-A/4FN0FYuhP5AO7yQq/o5ZJKEJAotfervot70Scgj6M=";
> +    sha256 = "sha256-UB51Rd0AWEfj6qTfrRSWK/dq9MdLCqYoR/Gjwf65ZQk=";
>    };
>  
>    vendorSha256 = "sha256-tgVImIfn1lPTYGXczoAxVta3L+VR0v13KowLIYQ7bwY=";
>  
> +  # some tests are racy, re-enable once upstream has fixed them

Do you remember which test was still racy, @winterqt?
