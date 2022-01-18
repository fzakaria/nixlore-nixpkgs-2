From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pdfstudioviewer: init at 2021.1.2
Date: Tue, 18 Jan 2022 09:26:45 +0000
Message-ID: <155146.rc786558822@nixpkgs.nixlore.dev>
In-Reply-To: <155146.patch.a5b5ef0d37b9@nixpkgs.nixlore.dev>
References: <155146@nixpkgs.nixlore.dev> <155146.patch.a5b5ef0d37b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155146#discussion_r786558822
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudioviewer/default.nix b/pkgs/applications/misc/pdfstudioviewer/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    jdk11 # only for unpacking .jar.pack files
> +  ];
> +
> +  desktopItems = [(makeDesktopItem {
> +       name = "${pname}${year}";
> +       desktopName = "PDF Studio";
> +       genericName = "View and edit PDF files";
> +       exec = "${pname} %f";

As for me it's overuse of pname, executable file name != pname semantically.
