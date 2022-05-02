From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geph: init at 4.5.0-beta.1
Date: Mon, 02 May 2022 07:53:30 +0000
Message-ID: <169326.rc862653646@nixpkgs.nixlore.dev>
In-Reply-To: <169326.patch.62a7b92e45bd@nixpkgs.nixlore.dev>
References: <169326@nixpkgs.nixlore.dev> <169326.patch.62a7b92e45bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169326#discussion_r862653646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +    };
> +
> +    cargoPatches = [ ./cargo.patch ];
> +
> +    cargoHash = "sha256-wJE9QW9X/LDfa32pUK7oUc+w1MSd1fVodk73ZcfZhSI=";
> +
> +    meta = geph-meta // {
> +      mainProgram = pname;

That is the default.
