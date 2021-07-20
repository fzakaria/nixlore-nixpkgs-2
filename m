From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Evolution etesync
Date: Tue, 20 Jul 2021 12:39:34 +0000
Message-ID: <130686.rc673084005@nixpkgs.nixlore.dev>
In-Reply-To: <130686.patch.6883e890c641@nixpkgs.nixlore.dev>
References: <130686@nixpkgs.nixlore.dev> <130686.patch.6883e890c641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130686#discussion_r673084005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution-etesync/default.nix b/pkgs/applications/networking/mailreaders/evolution/evolution-etesync/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    "-DFORCE_INSTALL_PREFIX=ON"
> +  ];
> +
> +   passthru = {
> +    updateScript = gnome.updateScript {
> +      packageName = "evolution-etesync";
> +    };
> +  };

```suggestion
  passthru = {
    updateScript = gnome.updateScript {
      packageName = "evolution-etesync";
    };
  };
```
