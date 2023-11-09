From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows10-icons: init at 1.0
Date: Thu, 09 Nov 2023 16:34:15 +0000
Message-ID: <237972.rc1388263526@nixpkgs.nixlore.dev>
In-Reply-To: <237972.rc1232371460@nixpkgs.nixlore.dev>
References: <237972@nixpkgs.nixlore.dev> <237972.rc1232371460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237972#discussion_r1388263526
X-GitHub-Login: Freed-Wu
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

#237651 has been merged. So I believe this change has been solved. :smile:
