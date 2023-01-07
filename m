From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: 4.2.2 -> 5.1.2
Date: Sat, 07 Jan 2023 21:06:43 +0000
Message-ID: <180653.rc1064047173@nixpkgs.nixlore.dev>
In-Reply-To: <180653.rc1061760822@nixpkgs.nixlore.dev>
References: <180653@nixpkgs.nixlore.dev> <180653.rc1061760822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180653#discussion_r1064047173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/zeek/broker/default.nix b/pkgs/applications/networking/ids/zeek/broker/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  src-3rdparty = fetchFromGitHub {
> +    owner = "zeek";
> +    repo = "zeek-3rdparty";
> +    rev = "eb87829547270eab13c223e6de58b25bc9a0282e";
> +    hash = "sha256-AVaKcRjF5ZiSR8aPSLBzSTeWVwGWW/aSyQJcN0Yhza0=";
> +  };
> +  caf' = caf.overrideAttrs (old: {
> +    version = "2022-11-17-zeek";

Then I think this would be the more canonical way

```suggestion
    version = "unstable-2022-11-17-zeek";
```
