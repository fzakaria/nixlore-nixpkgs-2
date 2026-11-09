From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Mon, 09 Nov 2026 06:18:09 +0000
Message-ID: <584100.rc4509951879@nixpkgs.nixlore.dev>
In-Reply-To: <584100.patch.cb9846218366@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev> <584100.patch.cb9846218366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#discussion_r4509951879
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109061809.98zJFekxzpst7o-IF195d9W7ua3Sk89Hxur1fIXviS8@z>

> diff --git a/pkgs/by-name/de/devpi-server/unwrapped.nix b/pkgs/by-name/de/devpi-server/unwrapped.nix
> @@ -117,6 +117,7 @@ buildPythonPackage (finalAttrs: {
>  
>    disabledTests = [
>      "test_fetch_later_deleted" # incompatible with newer pytest
> +    "test_doczip_uploaded_hook" # flaky test fails intermittently

I would like the comment to be a bit more descriptive, or just open an issue with the upstream and link it here.
