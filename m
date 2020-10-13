From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starboard: init at 0.4.0
Date: Tue, 13 Oct 2020 12:45:38 +0000
Message-ID: <99412.rc503920428@nixpkgs.nixlore.dev>
In-Reply-To: <99412.patch.fa4c32628d84@nixpkgs.nixlore.dev>
References: <99412@nixpkgs.nixlore.dev> <99412.patch.fa4c32628d84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99412#discussion_r503920428
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/starboard/default.nix b/pkgs/applications/networking/cluster/starboard/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    "-ldflags="
> +    "-s"
> +    "-w"
> +    "-X main.version=v${version}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Kubernetes-native security tool kit.";

```suggestion
    description = "Kubernetes-native security tool kit";
```

The `meta.description` has no punctuation marks in the end.
