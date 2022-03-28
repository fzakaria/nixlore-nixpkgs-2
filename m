From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evil-winrm: init at 3.3
Date: Mon, 28 Mar 2022 20:29:49 +0000
Message-ID: <153752.rc836822284@nixpkgs.nixlore.dev>
In-Reply-To: <153752.rc782405138@nixpkgs.nixlore.dev>
References: <153752@nixpkgs.nixlore.dev> <153752.rc782405138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153752#discussion_r836822284
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/evil-winrm/default.nix b/pkgs/tools/security/evil-winrm/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    cp evil-winrm.rb $out/bin/evil-winrm
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Hackplayers/evil-winrm";
> +    changelog = "https://github.com/Hackplayers/evil-winrm/releases/tag/v${version}";
> +    description = "WinRM shell for hacking/pentesting";
> +    license = licenses.lgpl3;

Thanks, fixed that & rebased onto master.
