From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_himalaya:_0.5.5_=E2=86=92_0.5.8?=
Date: Mon, 07 Mar 2022 05:09:24 +0000
Message-ID: <162465.rc820384459@nixpkgs.nixlore.dev>
In-Reply-To: <162465.patch.da10be948634@nixpkgs.nixlore.dev>
References: <162465@nixpkgs.nixlore.dev> <162465.patch.da10be948634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162465#discussion_r820384459
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
> @@ -46,7 +48,7 @@ rustPlatform.buildRustPackage rec {
>      description = "CLI email client written in Rust";
>      homepage = "https://github.com/soywod/himalaya";
>      changelog = "https://github.com/soywod/himalaya/blob/v${version}/CHANGELOG.md";
> -    license = licenses.bsd3;
> +    license = licenses.bsd4;

```suggestion
    license = licenses.bsdOriginal;
```

We use `licenses.bsdOriginal` for BSD-4-Clause and `licenses.bsdOriginalUC` for BSD-4-Clause-UC.
