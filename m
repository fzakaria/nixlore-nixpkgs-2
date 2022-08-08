From: "yeongsheng-tan" <yeongsheng-tan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: v8 fails to build on darwin
Date: Mon, 08 Aug 2022 04:48:51 +0000
Message-ID: <158076.c1207661681@nixpkgs.nixlore.dev>
In-Reply-To: <158076@nixpkgs.nixlore.dev>
References: <158076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158076#issuecomment-1207661681
X-GitHub-Login: yeongsheng-tan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YorikSar noted that v8 at version ‘v8-9.7.106.18’ has been marked broken since 14 May for x86_64-darwin. Latest version that shows a good build is [v8-9.7.106.18](https://search.nixos.org/packages?channel=unstable&show=v8&from=0&size=50&sort=relevance&type=packages&query=v8) !?!?

I have a RoR nix env project that relies on v8 at the above version, and needs to upgrade to ruby_3_1. So I had to perform a `nix flake update` to grab latest flakes. But now I am unable to get my `nix develop` dev shell to boot up with following error:

```Package ‘v8-9.7.106.18’ in /nix/store/8s6h654fj7inibkiikbd2h0hdv6k7ryx-source/pkgs/development/libraries/v8/default.nix:165 is marked as broken, refusing to evaluate.```

Is there any plan for the v8-9.7.106.18 fix soon? I am wondering how I can help to get this moving?
