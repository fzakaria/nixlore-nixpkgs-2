From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sketchybar: 2.8.2 -> 2.12.3
Date: Tue, 10 Jan 2023 14:59:11 +0000
Message-ID: <209260.rc1065889096@nixpkgs.nixlore.dev>
In-Reply-To: <209260.patch.c40708f924d3@nixpkgs.nixlore.dev>
References: <209260@nixpkgs.nixlore.dev> <209260.patch.c40708f924d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209260#discussion_r1065889096
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/private-frameworks.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/private-frameworks.nix
> @@ -15,6 +15,7 @@
>    SignpostMetrics = {};
>    PassKitCore = {};
>    SkyLight = {};
> +  DisplayServices = { inherit libobjc; };

`DisplayServices` is not used by public frameworks. Could you add a comment saying that sketchybar uses it?
