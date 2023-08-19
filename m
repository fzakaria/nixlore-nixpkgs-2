From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: 2.3.5 -> 2.3.6
Date: Sat, 19 Aug 2023 21:24:31 +0000
Message-ID: <249313.rc1299269794@nixpkgs.nixlore.dev>
In-Reply-To: <249313.patch.ab9cf80e428a@nixpkgs.nixlore.dev>
References: <249313@nixpkgs.nixlore.dev> <249313.patch.ab9cf80e428a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249313#discussion_r1299269794
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mixxx/default.nix b/pkgs/applications/audio/mixxx/default.nix
> @@ -52,13 +52,13 @@
> [...]
> +  version = "2.3.6";
>  
>    src = fetchFromGitHub {
>      owner = "mixxxdj";
>      repo = "mixxx";
>      rev = version;
> -    sha256 = "sha256-NAp7RoYSI6BRw7C0ejW4pCJJYx9BG8D+BGVCVTDrggQ=";
> +    sha256 = "sha256-VdgCsd/7vMFUleOU0ESoZDQ8yhQSsLZADVi4XI76Ouw=";

```suggestion
    hash = "sha256-VdgCsd/7vMFUleOU0ESoZDQ8yhQSsLZADVi4XI76Ouw=";
```
