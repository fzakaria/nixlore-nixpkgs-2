From: "bastibe" <bastibe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] soundfile: Fix build on aarch64-darwin
Date: Fri, 04 Mar 2022 10:45:46 +0000
Message-ID: <161668.rc819463369@nixpkgs.nixlore.dev>
In-Reply-To: <161668.rc818039606@nixpkgs.nixlore.dev>
References: <161668@nixpkgs.nixlore.dev> <161668.rc818039606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161668#discussion_r819463369
X-GitHub-Login: bastibe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soundfile/aarch64-darwin.patch b/pkgs/development/python-modules/soundfile/aarch64-darwin.patch
> @@ -0,0 +1,12 @@
> [...]
> +index b275081..517ef2a 100644
> +--- a/setup.py
> ++++ b/setup.py
> +@@ -16,6 +16,7 @@ MACOSX_VERSIONS = '.'.join([
> +     'macosx_10_6_intel',
> +     'macosx_10_9_intel',
> +     'macosx_10_9_x86_64',
> ++    'macosx_11_0_arm64',

Dear @azuwis, I will make note of the MACOSX_VERSIONS you used here, as you seem to employ a test suite that can ensure their correctness. I have struggled to find a working set of platform identifiers on macOS, so this is a big help. Thank you!
