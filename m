From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pythonPackages:_Add_aliases_=F0=9F=8E=89?=
Date: Fri, 19 Mar 2021 14:39:36 +0000
Message-ID: <116367.rc597731822@nixpkgs.nixlore.dev>
In-Reply-To: <116367.patch.b92a2bca03ba@nixpkgs.nixlore.dev>
References: <116367@nixpkgs.nixlore.dev> <116367.patch.b92a2bca03ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116367#discussion_r597731822
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -0,0 +1,34 @@
> [...]
> +                              (checkInPkgs n alias)))
> +                     aliases;
> +in
> +
> +  ### Deprecated aliases - for backward compatibility
> +
> +mapAliases ({
> +  smart_open = smart-open; # added 2021-03-14

```suggestion
  smart_open = smart-open; # added 2021-03-14
  google_api_python_client = google-api-python-client; # added 2021-03-19
  googleapis_common_protos = googleapis-common-protos; # added 2021-03-19
```
