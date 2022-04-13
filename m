From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: don't hardcode ssh to reduce rebuild amounts of openssh
Date: Wed, 13 Apr 2022 09:45:58 +0000
Message-ID: <166334.rc849293183@nixpkgs.nixlore.dev>
In-Reply-To: <166334.rc848482862@nixpkgs.nixlore.dev>
References: <166334@nixpkgs.nixlore.dev> <166334.rc848482862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166334#discussion_r849293183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -18,6 +18,7 @@
>  , withLibsecret ? false
>  , pkg-config, glib, libsecret
>  , gzip # needed at runtime by gitweb.cgi
> +, hardcodeSsh ? false

Fine for me. Pushing after I have generated the doc and then merging.
