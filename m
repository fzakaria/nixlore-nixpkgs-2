From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joincap: init at 0.10.2
Date: Sat, 19 Aug 2023 19:25:44 +0000
Message-ID: <250236.rc1299243390@nixpkgs.nixlore.dev>
In-Reply-To: <250236.patch.258d84bcd31e@nixpkgs.nixlore.dev>
References: <250236@nixpkgs.nixlore.dev> <250236.patch.258d84bcd31e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250236#discussion_r1299243390
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/joincap/default.nix b/pkgs/tools/security/joincap/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = with lib; {
> +    description = "Merge multiple pcap files together, gracefully";
> +    homepage = "https://github.com/assafmo/joincap";
> +    changelog = "https://github.com/assafmo/joincap/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

you forgot to configure nix-init :D
