From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable-linux-client: init at unstable-2017-10-27
Date: Sun, 10 Jan 2021 12:09:40 +0000
Message-ID: <107450.rc554558177@nixpkgs.nixlore.dev>
In-Reply-To: <107450.patch.6c004c06876a@nixpkgs.nixlore.dev>
References: <107450@nixpkgs.nixlore.dev> <107450.patch.6c004c06876a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107450#discussion_r554558177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/remarkable-linux-client/default.nix b/pkgs/applications/office/remarkable-linux-client/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchurl {
> +    url = "https://remarkable.engineering/remarkable-linux-client-0.0.5-16-1408-g7eca2b66.tgz";
> +    sha256 = "1305scjyi4b1wh4vr8ccszz11dvgwyka9hivyzv5j8ynqsnij58s";
> +  };
> +
> +  buildInputs = [ stdenv.cc.cc.lib libGLU libGL libsForQt512.karchive
> +                  qtbase qtdeclarative qtsvg qtbase qtwebsockets
> +                  qtquickcontrols qtquickcontrols2 qtgraphicaleffects ];

```suggestion
    qtbase qtdeclarative qtsvg qtbase qtwebsockets
    qtquickcontrols qtquickcontrols2 qtgraphicaleffects ];
```
