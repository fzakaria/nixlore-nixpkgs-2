From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flatbuffers: init at 1.12.0
Date: Sun, 15 Nov 2020 22:47:05 +0000
Message-ID: <103554.rc523825698@nixpkgs.nixlore.dev>
In-Reply-To: <103554.rc523823106@nixpkgs.nixlore.dev>
References: <103554@nixpkgs.nixlore.dev> <103554.rc523823106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103554#discussion_r523825698
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2191,6 +2191,8 @@ in {
>  
>    flask_wtf = callPackage ../development/python-modules/flask-wtf { };
>  
> +  flatbuffers = callPackage ../development/python-modules/flatbuffers { inherit (pkgs) flatbuffers; };

If it's short enough, personally, I would like to keep under 80 characters when possible. Like I said, it's just my preference, but I'm not adamant about it.
