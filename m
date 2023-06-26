From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rinetd: init at 0.73
Date: Mon, 26 Jun 2023 10:44:45 +0000
Message-ID: <234520.rc1241988869@nixpkgs.nixlore.dev>
In-Reply-To: <234520.rc1241901098@nixpkgs.nixlore.dev>
References: <234520@nixpkgs.nixlore.dev> <234520.rc1241901098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234520#discussion_r1241988869
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rinetd/default.nix b/pkgs/servers/rinetd/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    ./bootstrap
> +  '';
> +
> +  meta = with lib; {
> +    description = "TCP/UDP port redirector";
> +    homepage = "https://github.com/samhocevar/rinetd";
> +    changelog = "https://github.com/samhocevar/rinetd/blob/${src.rev}/CHANGES.md";
> +    license = licenses.gpl2Only;

Changed it, should be fine now right?
