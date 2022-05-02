From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geph: init at 4.5.0-beta.1
Date: Mon, 02 May 2022 07:53:06 +0000
Message-ID: <169326.rc862653420@nixpkgs.nixlore.dev>
In-Reply-To: <169326.patch.62a7b92e45bd@nixpkgs.nixlore.dev>
References: <169326@nixpkgs.nixlore.dev> <169326.patch.62a7b92e45bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169326#discussion_r862653420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph/cargo.patch b/pkgs/applications/networking/geph/cargo.patch
> @@ -0,0 +1,26 @@
> [...]
> +@@ -108,3 +108,6 @@ opt-level=3
> + debug=0
> + lto=true
> + 
> ++[patch.crates-io.conv]
> ++git = 'https://github.com/DanielKeep/rust-conv.git'
> ++rev = '9b7e41a5e1c0508ed58cf41066744d706bba10ed'
> +\ No newline at end of file

New lines are important for git.
