From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: 7.1-git -> 11.1
Date: Sat, 25 Jun 2022 04:01:49 +0000
Message-ID: <176923.rc906629935@nixpkgs.nixlore.dev>
In-Reply-To: <176923.patch.a739b7fdd733@nixpkgs.nixlore.dev>
References: <176923@nixpkgs.nixlore.dev> <176923.patch.a739b7fdd733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176923#discussion_r906629935
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/apitrace/default.nix b/pkgs/applications/graphics/apitrace/default.nix
> @@ -1,25 +1,20 @@
> [...]
> -  version = "7.1-572-g${builtins.substring 0 8 src.rev}";
> +  version = "11.1";
>  
>    src = fetchFromGitHub {
> -    sha256 = "11bwb0l8cr1bf9bj1s6cbmi77d5fy4qrphj9cgmcd8jpa862anp5";
> -    rev = "26966134f15d28f6b4a9a0a560017b3ba36d60bf";
> +    sha256 = "sha256-rvC6iVWNNxH11hzQvRTo+SQi9jEUCPWGSdJmKJe9SQ0=";
> +    rev = "refs/tags/11.1";

```suggestion
    rev = version;
```
