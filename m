From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnch: init at 2017-02-16
Date: Sat, 23 May 2020 16:22:04 +0000
Message-ID: <88694.rc429559288@nixpkgs.nixlore.dev>
In-Reply-To: <88694.patch.6cbffb93ef91@nixpkgs.nixlore.dev>
References: <88694@nixpkgs.nixlore.dev> <88694.patch.6cbffb93ef91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88694#discussion_r429559288
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lnch/default.nix b/pkgs/tools/misc/lnch/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "0skzrjnbxq1yj7y64cq7angp4wqnrgw1xp9v8vw9zp8f8zwmpy0y";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/mitchellh/gox";
> +    description = "A small go app that launches a process and moves it out of the process group";
> +    platforms = platforms.all;
> +    license = licenses.publicDomain; # really I don't know

I don't think the absence of a license places it in the public domain.
