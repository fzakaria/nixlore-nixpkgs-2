From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows10-icons: init at 1.0
Date: Fri, 16 Jun 2023 10:53:33 +0000
Message-ID: <237972.rc1232095848@nixpkgs.nixlore.dev>
In-Reply-To: <237972.rc1231616279@nixpkgs.nixlore.dev>
References: <237972@nixpkgs.nixlore.dev> <237972.rc1231616279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237972#discussion_r1232095848
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/windows10-icons/default.nix b/pkgs/data/icons/windows10-icons/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +      do install -d $dir $out/share/icons/windows10/$dir
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "Windows 10 icon theme";
> +    homepage = "http://b00merang.weebly.com/windows-10.html";
> +    license = licenses.gpl3;

Good point. I'm not really sure I want to be the one opening the flood gates and setting precedent either, but nonetheless I've committed the change - we'll see whether this gets merged or not I suppose. :)
