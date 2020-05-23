From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnch: init at 2017-02-16
Date: Sat, 23 May 2020 22:11:11 +0000
Message-ID: <88694.rc429582108@nixpkgs.nixlore.dev>
In-Reply-To: <88694.rc429559286@nixpkgs.nixlore.dev>
References: <88694@nixpkgs.nixlore.dev> <88694.rc429559286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88694#discussion_r429582108
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lnch/default.nix b/pkgs/tools/misc/lnch/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    owner = "oem";
> +    repo = pname;
> +    rev = "f24eed5392f01d2c8a9cfe9cdf70dcfbbf4b6b36";
> +    sha256 = "0skzrjnbxq1yj7y64cq7angp4wqnrgw1xp9v8vw9zp8f8zwmpy0y";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/mitchellh/gox";

Yes, I will fix it :/
