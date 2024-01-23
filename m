From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Allow adding external plugins
Date: Tue, 23 Jan 2024 09:50:33 +0000
Message-ID: <259275.rc1463004075@nixpkgs.nixlore.dev>
In-Reply-To: <259275.patch.a33b02fa9d66@nixpkgs.nixlore.dev>
References: <259275@nixpkgs.nixlore.dev> <259275.patch.a33b02fa9d66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259275#discussion_r1463004075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -501,6 +501,26 @@ The module update takes care of the new config syntax and the data itself (user
> [...]
> +      vendorHash = "<SRI hash>";
> +    };
> +  };
> +  ```
> +
> +  To get the necessary SRI hash, set `vendorHash = "";`. The build will fail and produce the correct `vendorHash` in the error message.
> +
> +  If you use this feature, updates to Caddy may require updating `vendorHash` by following these steps again.

```suggestion
  If you use this feature, updates to Caddy likely require updating `vendorHash` by following these steps again.
```
