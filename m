From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] CloudCompare, pdal, libe57format, MeshLabXML
Date: Thu, 25 Jun 2020 22:45:31 +0000
Message-ID: <91523.rc445878934@nixpkgs.nixlore.dev>
In-Reply-To: <91523.rc445874730@nixpkgs.nixlore.dev>
References: <91523@nixpkgs.nixlore.dev> <91523.rc445874730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91523#discussion_r445878934
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/LASzip/LASzip2.nix b/pkgs/development/libraries/LASzip/LASzip2.nix
> @@ -0,0 +1,21 @@
> [...]
> +  buildInputs = [cmake];
> +
> +  meta = {
> +    description = "Turn quickly bulky LAS files into compact LAZ files without information loss";
> +    homepage = https://laszip.org;
> +    license = stdenv.lib.licenses.lgpl2;
> +    maintainers = [ stdenv.lib.maintainers.michelk ];
> +    platforms = stdenv.lib.platforms.unix;

I agree with this taste, but I did not modify this because `LASzip2.nix` is a straight copy of the previous `LASzip.nix`.
