From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_malcontent:_0.7.0_=E2=86=92_0.8.0?=
Date: Thu, 23 Jul 2020 20:03:15 +0000
Message-ID: <93712.rc459696172@nixpkgs.nixlore.dev>
In-Reply-To: <93712.patch.097117cf72b5@nixpkgs.nixlore.dev>
References: <93712@nixpkgs.nixlore.dev> <93712.patch.097117cf72b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93712#discussion_r459696172
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/malcontent/better-separation.patch b/pkgs/development/libraries/malcontent/better-separation.patch
> @@ -22,14 +46,13 @@ index a6c477d..f7b2f0a 100644
>  +endif
>   if get_option('ui').enabled()
>     subdir('malcontent-control')
> - endif
> --subdir('pam')
> ++  subdir('help')

This line is possibly upstreamable. There should definitely be no need to install help when ui is not installed.
