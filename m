From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix firefox wrapper
Date: Fri, 04 Dec 2020 14:20:10 +0000
Message-ID: <105796.rc536132283@nixpkgs.nixlore.dev>
In-Reply-To: <105796.patch.d3a6a124cf1f@nixpkgs.nixlore.dev>
References: <105796@nixpkgs.nixlore.dev> <105796.patch.d3a6a124cf1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105796#discussion_r536132283
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -42,6 +42,7 @@ let
>      , extraPolicies ? {}
>      , firefoxLibName ? "firefox" # Important for tor package or the like
>      , extraExtensions ? [ ]

```suggestion
    , extraExtensions ? null
```
