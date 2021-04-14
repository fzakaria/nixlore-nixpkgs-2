From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: init at 0.1.1
Date: Wed, 14 Apr 2021 17:29:45 +0000
Message-ID: <119285.rc613441392@nixpkgs.nixlore.dev>
In-Reply-To: <119285.patch.78bdfddde198@nixpkgs.nixlore.dev>
References: <119285@nixpkgs.nixlore.dev> <119285.patch.78bdfddde198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119285#discussion_r613441392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signald/default.nix b/pkgs/applications/networking/instant-messengers/signald/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    rev = version;
> +    sha256 = "1ilmg0i1kw2yc7m3hxw1bqdpl3i9wwbj8623qmz9cxhhavbcd5i7";
> +    leaveDotGit = true;
> +  };
> +
> +  buildConfigJar = fetchurl {
> +    url =
> +      "https://dl.bintray.com/mfuerstenau/maven/gradle/plugin/de/fuerstenau/BuildConfigPlugin/1.1.8/BuildConfigPlugin-1.1.8.jar";

```suggestion
    url = "https://dl.bintray.com/mfuerstenau/maven/gradle/plugin/de/fuerstenau/BuildConfigPlugin/1.1.8/BuildConfigPlugin-1.1.8.jar";
```

Isn't bintray moving downloads?
