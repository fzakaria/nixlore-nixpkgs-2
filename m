From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonup-rs: init 0.6.0
Date: Tue, 24 Oct 2023 19:24:44 +0000
Message-ID: <259262.rc1370716346@nixpkgs.nixlore.dev>
In-Reply-To: <259262.r1695712259@nixpkgs.nixlore.dev>
References: <259262@nixpkgs.nixlore.dev> <259262.r1695712259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259262#discussion_r1370716346
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/protonup-rs/default.nix b/pkgs/applications/misc/protonup-rs/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  # Can't seem to make test work when enabled? Network access?
> +  # github::tests::test_fetch_data_from_tag
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Lib, CLI and GUI(wip) program to automate the installation and update of Proton-GE";
> +    homepage = "https://github.com/auyer/Protonup-rs/";
> +    mainProgram = "protonup-rs";

`mainProgram` defaults to `pname`, so you don't need to specify it explicitly here
```suggestion
```
