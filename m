From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meshnamed: init at 0.2.0
Date: Mon, 12 Dec 2022 16:00:16 +0000
Message-ID: <205657.rc1046019684@nixpkgs.nixlore.dev>
In-Reply-To: <205657.patch.b1dc695cbfd6@nixpkgs.nixlore.dev>
References: <205657@nixpkgs.nixlore.dev> <205657.patch.b1dc695cbfd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205657#discussion_r1046019684
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/meshnamed/default.nix b/pkgs/tools/networking/meshnamed/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  vendorSha256 = "sha256-kiNxB2R3Z6Z/Resr3r4jKCImVhyoOY55dEiV+JRUjDk=";
> +
> +  subPackages = [ "cmd/meshnamed" ];
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = with lib; {
> +    description = "Doomsday DNS";

```suggestion
    description = "A universal naming system for all IPv6-based mesh networks, including CJDNS and Yggdrasil";
```
