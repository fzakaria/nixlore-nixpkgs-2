From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptouch-print: init at 1.4.3
Date: Wed, 25 Nov 2020 22:50:01 +0000
Message-ID: <102155.rc530681381@nixpkgs.nixlore.dev>
In-Reply-To: <102155.patch.bc503a2de179@nixpkgs.nixlore.dev>
References: <102155@nixpkgs.nixlore.dev> <102155.patch.bc503a2de179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102155#discussion_r530681381
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ptouch-print/default.nix b/pkgs/misc/ptouch-print/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    libusb1
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Command line tool to print labels on Brother P-Touch printers on Linux";
> +    license = licenses.gpl3Plus;
> +    homepage = "https://mockmoon-cybernetics.ch/computer/p-touch2430pc/";
> +    maintainers = [ maintainers.shamilton ];

```suggestion
    maintainers = with maintainers; [ shamilton ];
```
