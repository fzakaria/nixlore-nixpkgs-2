From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gasp: init at 0.6.1
Date: Fri, 11 Mar 2022 16:22:40 +0000
Message-ID: <163633.rc824871783@nixpkgs.nixlore.dev>
In-Reply-To: <163633.patch.6ae894915c04@nixpkgs.nixlore.dev>
References: <163633@nixpkgs.nixlore.dev> <163633.patch.6ae894915c04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163633#discussion_r824871783
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gasp/default.nix b/pkgs/development/python-modules/gasp/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "gasp";
> +  version = "0.6.1";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-3h90H+E0pvDtpT/eQUsLjnnFholbxxk7K66exB6W3vo=";

```diff
-    sha256 = "sha256-3h90H+E0pvDtpT/eQUsLjnnFholbxxk7K66exB6W3vo=";
+    sha256 = "3h90H+E0pvDtpT/eQUsLjnnFholbxxk7K66exB6W3vo=";
```
