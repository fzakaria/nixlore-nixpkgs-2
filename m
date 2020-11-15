From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flatbuffers: init at 1.12.0
Date: Sun, 15 Nov 2020 22:42:19 +0000
Message-ID: <103554.rc523825099@nixpkgs.nixlore.dev>
In-Reply-To: <103554.rc523823106@nixpkgs.nixlore.dev>
References: <103554@nixpkgs.nixlore.dev> <103554.rc523823106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103554#discussion_r523825099
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2191,6 +2191,8 @@ in {
>  
>    flask_wtf = callPackage ../development/python-modules/flask-wtf { };
>  
> +  flatbuffers = callPackage ../development/python-modules/flatbuffers { inherit (pkgs) flatbuffers; };

Doing a cursory scroll through that file, it appears most imports like this are done in one line - I can change it if you like, but I do want to make sure first.
