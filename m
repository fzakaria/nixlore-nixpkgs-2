From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pulsar-client-cpp
Date: Tue, 30 Nov 2021 19:14:49 +0000
Message-ID: <146913.rc759585556@nixpkgs.nixlore.dev>
In-Reply-To: <146913.patch.3b8359a198d6@nixpkgs.nixlore.dev>
References: <146913@nixpkgs.nixlore.dev> <146913.patch.3b8359a198d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146913#discussion_r759585556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pulsar-client-cpp/default.nix b/pkgs/development/libraries/pulsar-client-cpp/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +        else "g++ test.cc -L $out/lib -I $out/include -lpulsar -o test" }
> +    '';
> +
> +    meta = with lib; {
> +      homepage = "https://pulsar.apache.org/docs/en/client-libraries-cpp";
> +      description = "Apache Pulsar C++ library";
> +
> +      platforms = [ "x86_64-darwin" "x86_64-linux" "aarch64-darwin"];

```suggestion
      description = "Apache Pulsar C++ library";
      platforms = [ "x86_64-darwin" "x86_64-linux" "aarch64-darwin"];
```
