From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Jetbrains update script fixes
Date: Wed, 20 Apr 2022 05:39:00 +0000
Message-ID: <167862.rc853743029@nixpkgs.nixlore.dev>
In-Reply-To: <167862.rc850049578@nixpkgs.nixlore.dev>
References: <167862@nixpkgs.nixlore.dev> <167862.rc850049578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167862#discussion_r853743029
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
> @@ -74,7 +74,7 @@
>      },
>      "rider": {
>        "update-channel": "Rider RELEASE",
> -      "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
> +      "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{versionMajorMinor}-{version}.Checked.tar.gz",

At this point, the links have reverted to the previous template ([example](https://download-cdn.jetbrains.com/rider/JetBrains.Rider-2022.1.tar.gz)). I think this change should be reversed.
