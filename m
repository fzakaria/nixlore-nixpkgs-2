From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Fri, 23 Apr 2021 06:50:50 +0000
Message-ID: <120009.rc618979892@nixpkgs.nixlore.dev>
In-Reply-To: <120009.rc618962668@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.rc618962668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r618979892
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debian-inspector/default.nix b/pkgs/development/python-modules/debian-inspector/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    "test_get_paragraph_data_from_file__signed_from_dsc_does_not_crash_if_signature_not_removed"
> +    "test_get_paragraph_data_from_file__signed_from_dsc_can_remove_signature"
> +    "test_DebianCopyright_from_file__from_copyrights_dep5_dropbear"
> +    "test_DebianCopyright_from_file__from_copyrights_dep5_3"
> +    "test_DebianCopyright_from_file__from_copyrights_dep5_1"
> +    "test_parse_contents_ubuntu_with_header_plain"
> +    "test_parse_contents_debian_no_header_gzipped"
> +  ];

Thanks for reminding me. https://github.com/nexB/debian-inspector/issues/14
