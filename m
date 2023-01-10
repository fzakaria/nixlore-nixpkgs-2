From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sketchybar: 2.8.2 -> 2.12.3
Date: Tue, 10 Jan 2023 15:05:19 +0000
Message-ID: <209260.rc1065896588@nixpkgs.nixlore.dev>
In-Reply-To: <209260@nixpkgs.nixlore.dev>
References: <209260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209260#discussion_r1065896588
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
> @@ -43,6 +43,7 @@ with frameworks; with libs; {
>    DiscRecording           = { inherit libobjc CoreServices IOKit; };
>    DiscRecordingUI         = {};
>    DiskArbitration         = { inherit IOKit; };
> +  DisplayServices         = {};

This is not necessary.
