From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] furtherance: 1.6.0 -> 1.7.0
Date: Sat, 15 Apr 2023 22:21:50 +0000
Message-ID: <225656.rc1167644300@nixpkgs.nixlore.dev>
In-Reply-To: <225656.rc1167639325@nixpkgs.nixlore.dev>
References: <225656@nixpkgs.nixlore.dev> <225656.rc1167639325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225656#discussion_r1167644300
X-GitHub-Login: CaptainJawZ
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

Well the reason is because v1.7.0 doesn't have the cargo dependencies updated, so it wont build, it was the dependency after that which introduced the fix that makes it build without issues, when 1.7.x comes out I'll put it back to version instead of rev.
