From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glooctl: init at 1.10.6
Date: Wed, 09 Feb 2022 17:56:22 +0000
Message-ID: <154477.rc802942216@nixpkgs.nixlore.dev>
In-Reply-To: <154477.patch.f5be6f48ff8e@nixpkgs.nixlore.dev>
References: <154477@nixpkgs.nixlore.dev> <154477.patch.f5be6f48ff8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154477#discussion_r802942216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/glooctl/default.nix b/pkgs/applications/networking/cluster/glooctl/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ldflags = [ "-s" "-w" "-X github.com/solo-io/gloo/pkg/version.Version=${version}" ];
> +
> +  meta = with lib; {
> +    description = "glooctl is the unified CLI for Gloo";
> +    homepage = "https://docs.solo.io/gloo-edge/latest/reference/cli/glooctl/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ nelsonjeppesen ];
> +    platforms = platforms.unix;

```suggestion
```
That is the default and should not be repeated.
