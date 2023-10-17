From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: 2.10.2 -> 3.5.0, pythonPackages.pulsar: init at 3.4.1
Date: Tue, 17 Oct 2023 11:07:24 +0000
Message-ID: <243288.rc1361931793@nixpkgs.nixlore.dev>
In-Reply-To: <243288.patch.8873c496a20a@nixpkgs.nixlore.dev>
References: <243288@nixpkgs.nixlore.dev> <243288.patch.8873c496a20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243288#discussion_r1361931793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpulsar/default.nix b/pkgs/development/libraries/libpulsar/default.nix
> @@ -92,11 +76,11 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> -    homepage = "https://pulsar.apache.org/docs/en/client-libraries-cpp";
> +    homepage = "https://pulsar.apache.org/docs/3.0.x/client-libraries-cpp/";

```suggestion
    homepage = "https://pulsar.apache.org/docs/3.1.x/client-libraries-cpp/";
```
why do the version numbers not match up? strange
