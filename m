From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] home-assistant: 2023.2.5 -> 2023.3.0
Date: Thu, 02 Mar 2023 19:35:10 +0000
Message-ID: <219095.rc1123613383@nixpkgs.nixlore.dev>
In-Reply-To: <219095.patch.700ef6af814b@nixpkgs.nixlore.dev>
References: <219095@nixpkgs.nixlore.dev> <219095.patch.700ef6af814b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219095#discussion_r1123613383
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vulcan-api/default.nix b/pkgs/development/python-modules/vulcan-api/default.nix
> @@ -25,14 +25,14 @@ buildPythonPackage rec {
>      owner = "kapi2289";
>      repo = pname;
>      rev = "refs/tags/v${version}";
> -    sha256 = "sha256-0V1skTJdiL04jVKsMb0Kysbw36bQ3EAJG3YT7ik36zQ=";
> +    sha256 = "sha256-5Tj611p4wYn7GjoCtCTRhUZkKyAJglHcci76ciVFWik=";

```suggestion
    hash = "sha256-5Tj611p4wYn7GjoCtCTRhUZkKyAJglHcci76ciVFWik=";
```
