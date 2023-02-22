From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.notifications-android-tv: init at 1.0.0
Date: Wed, 22 Feb 2023 14:47:29 +0000
Message-ID: <217684.rc1114428460@nixpkgs.nixlore.dev>
In-Reply-To: <217684.patch.566b3e38ab8c@nixpkgs.nixlore.dev>
References: <217684@nixpkgs.nixlore.dev> <217684.patch.566b3e38ab8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217684#discussion_r1114428460
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notifications-android-tv/default.nix b/pkgs/development/python-modules/notifications-android-tv/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    httpx
> +  ];
> +
> +  pythonImportsCheck = [ "notifications_android_tv" ];
> +
> +  meta = with lib; {
> +    description = "Python API for sending notifications to Android/Fire TVs";
> +    homepage = "https://pypi.org/project/notifications-android-tv/";

With a changelog entry, in the future tools can show this in the PR description and add it to the commit message. Using upstream's primary web presence is more of an opinionated change.

```suggestion
    homepage = "https://github.com/engrbm87/notifications_android_tv";
    changelog = "https://github.com/engrbm87/notifications_android_tv/blob/${version}/CHANGES.rst";
```
