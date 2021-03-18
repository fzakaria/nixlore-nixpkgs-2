From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] perlPackages.Mojolicious: 8.71 -> 9.10
Date: Thu, 18 Mar 2021 08:43:06 +0000
Message-ID: <114065.rc596652181@nixpkgs.nixlore.dev>
In-Reply-To: <114065.patch.69d546054a6f@nixpkgs.nixlore.dev>
References: <114065@nixpkgs.nixlore.dev> <114065.patch.69d546054a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114065#discussion_r596652181
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/convos/default.nix b/pkgs/applications/networking/irc/convos/default.nix
> @@ -6,13 +6,13 @@ with lib;
> [...]
>    src = fetchFromGitHub {
> -    owner = "Nordaaker";
> +    owner = "convos-chat";
>      repo = pname;
> -    rev = version;
> -    sha256 = "08k8dqdgz2b3p8g1zfg9i74r5nm1w0sqdm759d1f3jcyp737r47x";
> +    rev = "v${version}";
> +    sha256 = "0vr2dv3rmdvn8q9gj5fgym42lkhhaha4z0f4jw0yssnawwvk5q8h";

```suggestion
    sha256 = "0b3c8hj9cjmpzy9k949vdv1y3v7b94nh0mq15rcv3ax0sj3gd0qr";
```
