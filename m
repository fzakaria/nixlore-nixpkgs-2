From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dav1d: 1.0.0 -> 1.1.0
Date: Tue, 28 Feb 2023 18:59:35 +0000
Message-ID: <218004.rc1120629512@nixpkgs.nixlore.dev>
In-Reply-To: <218004.patch.4040da1900d3@nixpkgs.nixlore.dev>
References: <218004@nixpkgs.nixlore.dev> <218004.patch.4040da1900d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218004#discussion_r1120629512
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dav1d/default.nix b/pkgs/development/libraries/dav1d/default.nix
> @@ -10,14 +10,13 @@ assert useVulkan -> withExamples;
> [...]
> -  src = fetchFromGitLab {
> -    domain = "code.videolan.org";
> +  src = fetchFromGitHub {
>      owner = "videolan";
>      repo = pname;
> -    rev = version;
> -    sha256 = "sha256-RVr7NFVxY+6MBD8NV7eMW8TEWuCgcfqpula1o1VZe0o=";
> +    rev = "${version}";

```suggestion
    rev = version;
```
why not leave it like that?
