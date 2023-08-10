From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SP800-90B_EntropyAssessment: init at 1.1.6
Date: Thu, 10 Aug 2023 20:33:42 +0000
Message-ID: <246568.rc1290650918@nixpkgs.nixlore.dev>
In-Reply-To: <246568.patch.188e5aea141b@nixpkgs.nixlore.dev>
References: <246568@nixpkgs.nixlore.dev> <246568.patch.188e5aea141b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246568#discussion_r1290650918
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/SP800-90B_EntropyAssessment/default.nix b/pkgs/tools/misc/SP800-90B_EntropyAssessment/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "SP800-90B_EntropyAssessment";
> +  version = "1.1.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "usnistgov";
> +    repo = "SP800-90B_EntropyAssessment";
> +    rev = "v${version}";
> +    sha256 = "sha256-KZQ7kC0PbBkjLEQZIqYakQ91OvCxruhdfUwiRHtno3w=";

```suggestion
    hash = "sha256-KZQ7kC0PbBkjLEQZIqYakQ91OvCxruhdfUwiRHtno3w=";
```
