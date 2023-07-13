From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Thu, 13 Jul 2023 13:09:48 +0000
Message-ID: <201562.rc1262536734@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1262533911@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1262533911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1262536734
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    longDescription = ''
> +      The system controls table is not included as it does not presently compile with glibc >= 2.32.
> +      For more information, refer to https://github.com/osquery/osquery/issues/7823
> +    '';
> +    homepage = "https://osquery.io";
> +    license = licenses.bsd3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ znewman01 ];

ahah, I'm actually not sure to be able to maintain it...
