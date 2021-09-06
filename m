From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcp9020cdw{lpr,-cupswrapper}: init at 1.1.2
Date: Mon, 06 Sep 2021 13:38:04 +0000
Message-ID: <136897.rc702909180@nixpkgs.nixlore.dev>
In-Reply-To: <136897@nixpkgs.nixlore.dev>
References: <136897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136897#discussion_r702909180
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother-9020cdw/default.nix b/pkgs/misc/cups/drivers/brother-9020cdw/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "http://www.brother.com/";
> +    description = "Brother ${model} printer driver";
> +    license = licenses.unfree;
> +    platforms = platforms.linux;
> +    downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=gb&lang=en&prod=${model}_eu&os=128";
> +    maintainers = [ ];

Would you like to maintain this package by adding yourself in [`maintainers/maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) (with a separate commit) then update the `maintainers` field here?
