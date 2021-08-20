From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndpi: 3.4 -> 4.0
Date: Fri, 20 Aug 2021 22:24:40 +0000
Message-ID: <134234.rc693246266@nixpkgs.nixlore.dev>
In-Reply-To: <134234.patch.e878e9c5a57b@nixpkgs.nixlore.dev>
References: <134234@nixpkgs.nixlore.dev> <134234.patch.e878e9c5a57b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134234#discussion_r693246266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ndpi/default.nix b/pkgs/development/libraries/ndpi/default.nix
> @@ -1,22 +1,31 @@
> [...]
>  
>    configureScript = "./autogen.sh";
>  
>    nativeBuildInputs = [which autoconf automake libtool];
>    buildInputs = [
>      libpcap
> +    json_c
>      pkg-config

```suggestion
```
