From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snooze: init at 0.4
Date: Thu, 15 Oct 2020 20:52:56 +0000
Message-ID: <96698.rc505839536@nixpkgs.nixlore.dev>
In-Reply-To: <96698.patch.35943384eaf4@nixpkgs.nixlore.dev>
References: <96698@nixpkgs.nixlore.dev> <96698.patch.35943384eaf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96698#discussion_r505839536
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/snooze/default.nix b/pkgs/tools/system/snooze/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  };
> +  makeFlags = [ "DESTDIR=$(out)" "PREFIX=/" ];
> +
> +  meta = with stdenv.lib; {
> +    description =
> +      "Tool for waiting until a particular time and then running a command.";
> +    maintainers = with maintainers; [ kaction ];
> +    license = licenses.publicDomain;

This work appears to be dual licensed public domain and CC0. I think CC0 is preferred because some jurisdictions don't recognize public domain.
