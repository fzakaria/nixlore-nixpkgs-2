From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_himalaya:_0.5.5_=E2=86=92_0.5.8?=
Date: Mon, 07 Mar 2022 05:08:10 +0000
Message-ID: <162465.rc820384108@nixpkgs.nixlore.dev>
In-Reply-To: <162465.patch.da10be948634@nixpkgs.nixlore.dev>
References: <162465@nixpkgs.nixlore.dev> <162465.patch.da10be948634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162465#discussion_r820384108
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
> @@ -34,6 +34,8 @@ rustPlatform.buildRustPackage rec {
>        openssl
>      ];
>  
> +  cargoTestFlags = "--lib";

```suggestion
  cargoTestFlags = [ "--lib" ];
```
