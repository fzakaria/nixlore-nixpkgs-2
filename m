From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfk8s: init at 0.1.0
Date: Fri, 12 Mar 2021 16:22:50 +0000
Message-ID: <115544.rc593296772@nixpkgs.nixlore.dev>
In-Reply-To: <115544.rc593106452@nixpkgs.nixlore.dev>
References: <115544@nixpkgs.nixlore.dev> <115544.rc593106452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115544#discussion_r593296772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tfk8s/default.nix b/pkgs/tools/misc/tfk8s/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  runVend = true;
> +
> +  buildFlagsArray = [
> +    "-ldflags="
> +    "-s"
> +    "-w"
> +    "-X main.toolVersion=${version}"
> +    "-X main.builtBy=nixpkgs"

Coping from another package does not mean it is right. nixpkgs is big and there are lots of old packages which needs updating but we can leave it like this.
