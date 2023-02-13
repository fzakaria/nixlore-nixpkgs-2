From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgo: init at 0.5.1
Date: Mon, 13 Feb 2023 14:30:32 +0000
Message-ID: <216141.rc1104547528@nixpkgs.nixlore.dev>
In-Reply-To: <216141.patch.e13d49d686aa@nixpkgs.nixlore.dev>
References: <216141@nixpkgs.nixlore.dev> <216141.patch.e13d49d686aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216141#discussion_r1104547528
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wgo/default.nix b/pkgs/development/tools/wgo/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  vendorSha256 = "sha256-jxyO3MGrC+y/jJuwur/+tLIsbxGnT57ZXYzaf1lCv7A=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  subPackages = [ "." ];
> +
> +  meta = with lib; {
> +    description = "Live reload for Go apps. Watch arbitrary files and respond with arbitrary commands. Supports running multiple invocations in parallel.";

```suggestion
    description = "Live reload for Go apps";
```

Descriptions should be short, only one sentence.
