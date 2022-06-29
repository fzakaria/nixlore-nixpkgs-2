From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] colima: 0.4.2 -> 0.4.4
Date: Wed, 29 Jun 2022 09:06:20 +0000
Message-ID: <179522.rc909386508@nixpkgs.nixlore.dev>
In-Reply-To: <179522.patch.bcf4d832b25b@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev> <179522.patch.bcf4d832b25b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522#discussion_r909386508
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -49,6 +61,6 @@ buildGo118Module rec {
>      description = "Container runtimes on MacOS with minimal setup";

```suggestion
    description = "Container runtimes on MacOS (and Linux) with minimal setup";
```

Without this clarification it doesn't make sense to leave the `platform` default that is darwin & linux
