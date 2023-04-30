From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mymcplus: init at 3.0.5
Date: Sun, 30 Apr 2023 00:13:46 +0000
Message-ID: <222015.rc1181143969@nixpkgs.nixlore.dev>
In-Reply-To: <222015.rc1181132698@nixpkgs.nixlore.dev>
References: <222015@nixpkgs.nixlore.dev> <222015.rc1181132698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222015#discussion_r1181143969
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mymcplus/default.nix b/pkgs/tools/filesystems/mymcplus/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    wxPython_4_2
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://git.sr.ht/~thestr4ng3r/mymcplus";
> +    description = "A PlayStation 2 memory card manager";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ ];

Not for this package. I was ok adopting ukmm because I wanted to use it as a replacement for bcml, but I wouldn't actually use this.
