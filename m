From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airscan: init at 0.3
Date: Sun, 10 Sep 2023 10:32:28 +0000
Message-ID: <254368.rc1320742396@nixpkgs.nixlore.dev>
In-Reply-To: <254368.patch.2c3cc38221e1@nixpkgs.nixlore.dev>
References: <254368@nixpkgs.nixlore.dev> <254368.patch.2c3cc38221e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254368#discussion_r1320742396
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airscan/package.nix b/pkgs/by-name/ai/airscan/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    hash = "sha256-gk0soDzrsFBh+SrWcfO/quW6JweX6MthOigTHcaq1oE=";
> +  };
> +
> +  vendorHash = "sha256-I5JRGaff6OIwx4q7BjpFwvJiQe4kw03V8+McYPcJhho=";
> +
> +  meta = with lib; {
> +    description = "Package to scan paper documents using the Apple AirScan (eSCL) protocol";
> +    homepage = "https://github.com/stapelberg/airscan";

The changelog entry could be picked-up by tools (e.g., `nix-update`) to add a link to the release notes to the commit messages.

```suggestion
    homepage = "https://github.com/stapelberg/airscan";
    changelog = "https://github.com/stapelberg/airscan/releases/tag/v${version}";
```
