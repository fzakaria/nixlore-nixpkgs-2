From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-iot-securetunneling-localproxy: init at 2.0.1
Date: Thu, 09 Sep 2021 08:30:53 +0000
Message-ID: <137163.rc705108926@nixpkgs.nixlore.dev>
In-Reply-To: <137163.patch.a3ce91cbc2f0@nixpkgs.nixlore.dev>
References: <137163@nixpkgs.nixlore.dev> <137163.patch.a3ce91cbc2f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137163#discussion_r705108926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/aws-iot-securetunneling-localproxy/default.nix b/pkgs/tools/virtualization/aws-iot-securetunneling-localproxy/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "aws-iot-securetunneling-localproxy";
> +  version = "2.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner  = "aws-samples";
> +    repo   = pname;
> +    rev    = "v${version}";

```suggestion
    owner = "aws-samples";
    repo = pname;
    rev = "v${version}";
```
our formatting tools do not suppor this.
