From: "mradke" <mradke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] furtherance: 1.6.0 -> 1.7.0
Date: Sat, 15 Apr 2023 21:23:05 +0000
Message-ID: <225656.rc1167639325@nixpkgs.nixlore.dev>
In-Reply-To: <225656@nixpkgs.nixlore.dev>
References: <225656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225656#discussion_r1167639325
X-GitHub-Login: mradke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/furtherance/default.nix b/pkgs/applications/misc/furtherance/default.nix
> @@ -3,19 +3,19 @@
> [...]
> +  version = "1.7.0";
>  
>    src = fetchFromGitHub {
>      owner = "lakoliu";
>      repo = "Furtherance";
> -    rev = "v${version}";
> -    sha256 = "xshZpwL5AQvYSPoyt9Qutaym5IGBQHWwz4ev3xnVcSk=";
> +    rev = "dff62a9e31ff85305eb2d70b036ee25c90e4feeb";

Just a question: why not keep using the tag as rev? I think the upstream project is correctly tagged.
