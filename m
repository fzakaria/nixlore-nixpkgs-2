From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookletimposer: add new package
Date: Sat, 18 Jun 2022 06:31:39 +0000
Message-ID: <176272.rc900705548@nixpkgs.nixlore.dev>
In-Reply-To: <176272.rc889599128@nixpkgs.nixlore.dev>
References: <176272@nixpkgs.nixlore.dev> <176272.rc889599128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176272#discussion_r900705548
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/bookletimposer/i18n.patch b/pkgs/applications/office/bookletimposer/i18n.patch
> @@ -0,0 +1,19 @@
> [...]
> +-domain=bookletimposer
> +--- a/setup.py	2022-06-04 17:25:18.020872735 +0200
> ++++ b/setup.py	2022-06-04 17:25:23.075884898 +0200
> +@@ -115,7 +115,6 @@ It allows:
> +       requires = ['gtk', 'PyPDF2'],
> +       cmdclass = { "build" :            build_extra.build_extra,
> +                    "build_uiheaders" :  build_uiheaders,
> +-                   "build_i18n" :       build_i18n.build_i18n,

It breaks the build and I couldn't get it to work. For the record we also tried making a flatpak and the i18n stuff didn't work there either without explicitly removing it.
