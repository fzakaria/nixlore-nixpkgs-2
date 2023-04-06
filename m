From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwru: init at 0.0.9
Date: Thu, 06 Apr 2023 13:53:30 +0000
Message-ID: <224886.rc1159834803@nixpkgs.nixlore.dev>
In-Reply-To: <224886.patch.b4bf80033616@nixpkgs.nixlore.dev>
References: <224886@nixpkgs.nixlore.dev> <224886.patch.b4bf80033616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224886#discussion_r1159834803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pwru/default.nix b/pkgs/tools/networking/pwru/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  ldflags = [ "-s" "-w" "-X github.com/cilium/pwru/internal/pwru.Version=${version}" ];
> +
> +  meta = with lib; {
> +    description = "Packet, where are you? -- eBPF-based Linux kernel networking debugger";
> +    homepage = "https://github.com/cilium/pwru";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ ];

Who are we going to write in this?
