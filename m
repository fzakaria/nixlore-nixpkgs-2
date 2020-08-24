From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdragon: Init at 1.1.1
Date: Mon, 24 Aug 2020 16:02:33 +0000
Message-ID: <95925.rc475723076@nixpkgs.nixlore.dev>
In-Reply-To: <95925.rc475246114@nixpkgs.nixlore.dev>
References: <95925@nixpkgs.nixlore.dev> <95925.rc475246114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95925#discussion_r475723076
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xdragon/default.nix b/pkgs/applications/misc/xdragon/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "xdragon";
> +  version = "1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "mwh";
> +    repo = "dragon";
> +    rev = "v${version}";
> +    sha256 = "sha256-Kq/wiqj9I6W6BnX24Ar7Y4v7PAaXaXEwl80dANL4/zk=";

you can see the discussions here: https://github.com/NixOS/nixpkgs/pull/89308

essentially, the min-version needs to be at a version which supports it. And I believe it's still at 2.0, but needs to be at 2.2 (could have changed recently)
