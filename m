From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs/applications: switch to fetchFromGitHub part 1
Date: Tue, 02 Nov 2021 18:39:10 +0000
Message-ID: <144241.rc741369583@nixpkgs.nixlore.dev>
In-Reply-To: <144241.patch.221ec72f0ed9@nixpkgs.nixlore.dev>
References: <144241@nixpkgs.nixlore.dev> <144241.patch.221ec72f0ed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144241#discussion_r741369583
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hydrogen/0.nix b/pkgs/applications/audio/hydrogen/0.nix
> @@ -1,19 +1,41 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/hydrogen-music/hydrogen/archive/${version}.tar.gz";
> -    sha256 = "1dy2jfkdw0nchars4xi4isrz66fqn53a9qk13bqza7lhmsg3s3qy";
> +  src = fetchFromGitHub {
> +    owner = "hydrogen-music";
> +    repo = "hydrogen";
> +    rev = version;
> +    sha256 = "sha256-7rnSNsnQ1JTt2yGbEe+m1E9LsRovEH3IlN+QkJzDAYg=";

```suggestion
    sha256 = "sha256-6ycNUcumtAEl/6XbIpW6JglGv4nNOdMrOJ1nvJg3z/c=";
```
