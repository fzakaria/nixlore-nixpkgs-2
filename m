From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows10-icons: init at 1.0
Date: Fri, 16 Jun 2023 15:01:12 +0000
Message-ID: <237972.rc1232371460@nixpkgs.nixlore.dev>
In-Reply-To: <237972.r1483716891@nixpkgs.nixlore.dev>
References: <237972@nixpkgs.nixlore.dev> <237972.r1483716891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237972#discussion_r1232371460
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/windows10-icons/default.nix b/pkgs/data/icons/windows10-icons/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "Windows 10 icon theme";
> +    homepage = "http://b00merang.weebly.com/windows-10.html";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ mib ];

Please add your user to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix first.

See https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers
