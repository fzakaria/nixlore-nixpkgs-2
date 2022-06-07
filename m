From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Tue, 07 Jun 2022 09:55:28 +0000
Message-ID: <176661.rc891018835@nixpkgs.nixlore.dev>
In-Reply-To: <176661.patch.25ccd71ff83a@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev> <176661.patch.25ccd71ff83a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#discussion_r891018835
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -60,3 +60,34 @@ Some common issues when packaging software for Darwin:
>    ```
>  
>    The package `xcbuild` can be used to build projects that really depend on Xcode. However, this replacement is not 100% compatible with Xcode and can occasionally cause issues.
> +
> +- x86_64-darwin uses the 10.12 SDK by default, which is is built from the Apple open source releases. For software that is not

```suggestion
- x86_64-darwin uses the 10.12 SDK by default, which is built from the Apple open source releases. For software that is not
```
