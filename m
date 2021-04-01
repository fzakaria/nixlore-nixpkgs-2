From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Miscellaneous metadata updates
Date: Thu, 01 Apr 2021 12:16:55 +0000
Message-ID: <118172.rc605607445@nixpkgs.nixlore.dev>
In-Reply-To: <118172.rc605243105@nixpkgs.nixlore.dev>
References: <118172@nixpkgs.nixlore.dev> <118172.rc605243105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118172#discussion_r605607445
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dstat/default.nix b/pkgs/os-specific/linux/dstat/default.nix
> @@ -37,5 +37,6 @@ python3Packages.buildPythonApplication rec {
>      license = licenses.gpl2;
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ ];
> +    changelog = "https://raw.githubusercontent.com/dstat-real/dstat/v${version}/ChangeLog";

`dool` is not in nixpkgs. Please only remove `dstat` once `dool` is availble.
