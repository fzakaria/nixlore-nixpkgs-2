From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flintlock: init at 0.1.0-alpha.9
Date: Fri, 11 Mar 2022 16:24:35 +0000
Message-ID: <163625.rc824873283@nixpkgs.nixlore.dev>
In-Reply-To: <163625.patch.ea80be6ad247@nixpkgs.nixlore.dev>
References: <163625@nixpkgs.nixlore.dev> <163625.patch.ea80be6ad247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163625#discussion_r824873283
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/flintlock/default.nix b/pkgs/applications/virtualization/flintlock/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "flintlock";
> +  version = "0.1.0-alpha.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "weaveworks";
> +    repo = "flintlock";
> +    rev = "v${version}";
> +    sha256 = "sha256-Xw3g2wh0fPUknSuAKoJL3jxVZS50wSPZ9Wz05zkTVXM=";

```diff
-    sha256 = "sha256-Xw3g2wh0fPUknSuAKoJL3jxVZS50wSPZ9Wz05zkTVXM=";
+    sha256 = "Xw3g2wh0fPUknSuAKoJL3jxVZS50wSPZ9Wz05zkTVXM=";
```
