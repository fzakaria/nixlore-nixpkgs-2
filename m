From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmid: 1.8.1 -> 1.8.3
Date: Tue, 12 Apr 2022 04:17:47 +0000
Message-ID: <166958.rc847949106@nixpkgs.nixlore.dev>
In-Reply-To: <166958.patch.554fc3d6274d@nixpkgs.nixlore.dev>
References: <166958@nixpkgs.nixlore.dev> <166958.patch.554fc3d6274d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166958#discussion_r847949106
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/gmid/default.nix b/pkgs/servers/gemini/gmid/default.nix
> @@ -2,13 +2,13 @@
> [...]
>      owner = "omar-polo";
>      repo = pname;
>      rev = version;
> -    hash = "sha256-XNif164C5b5sVsZW7sy0id4qM/mJzg3RhoHbwJuJqDk=";
> +    hash = "sha256-vghoPsyGspPn22Kl61qiaALS2R243JSuS80uKFBHc9k=";
>    };
>  
>    nativeBuildInputs = [ bison which ];

Not sure, can you check whether `which` is still needed (https://github.com/omar-polo/gmid/commit/12fcba2f80034356e75d73380d22012fd72476a8, https://github.com/omar-polo/gmid/commit/9db5e7051ebb37a9078e79ca46daf7f8f8f3f963)?

(If it is not needed, will be nice to remove it from both args and nativeBuildInputs)
