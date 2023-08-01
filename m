From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sso-cli: 1.9.10 -> 1.10.0
Date: Tue, 01 Aug 2023 21:07:55 +0000
Message-ID: <246464.rc1281155307@nixpkgs.nixlore.dev>
In-Reply-To: <246464.patch.61d7bd058557@nixpkgs.nixlore.dev>
References: <246464@nixpkgs.nixlore.dev> <246464.patch.61d7bd058557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246464#discussion_r1281155307
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/aws-sso-cli/default.nix b/pkgs/tools/admin/aws-sso-cli/default.nix
> @@ -6,13 +6,13 @@
> [...]
> +  version = "1.10.0";
>  
>    src = fetchFromGitHub {
>      owner = "synfinatic";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-hDXCH5B4bc0SKv/qzk92bPm366LmdYWTuVVn8KI0avo=";
> +    sha256 = "sha256-Kcjg2xzW8l/3RViJri1UpG36YkmbHbXIKkDQnVr/26g=";

```suggestion
    hash = "sha256-Kcjg2xzW8l/3RViJri1UpG36YkmbHbXIKkDQnVr/26g=";
```
