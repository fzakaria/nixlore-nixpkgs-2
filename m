From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exifprobe: init at unstable-2018-06-19
Date: Tue, 27 Oct 2020 09:10:06 +0000
Message-ID: <101822.rc512522759@nixpkgs.nixlore.dev>
In-Reply-To: <101822.patch.35f812848eb9@nixpkgs.nixlore.dev>
References: <101822@nixpkgs.nixlore.dev> <101822.patch.35f812848eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101822#discussion_r512522759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1215,6 +1215,8 @@ in
>  
>    androidsdk_9_0 = androidenv.androidPkgs_9_0.androidsdk;
>  
> +  angr = callPackage ../tools/security/angr { };

I think you commited this by acident.
