From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: init at 0.8.0
Date: Tue, 21 Jul 2020 08:09:15 +0000
Message-ID: <93529.rc457914898@nixpkgs.nixlore.dev>
In-Reply-To: <93529.rc457724538@nixpkgs.nixlore.dev>
References: <93529@nixpkgs.nixlore.dev> <93529.rc457724538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93529#discussion_r457914898
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/cloud-hypervisor/default.nix b/pkgs/applications/virtualization/cloud-hypervisor/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/cloud-hypervisor/cloud-hypervisor";
> +    description = "Open source Virtual Machine Monitor (VMM) that runs on top of KVM";
> +    changelog = "https://github.com/cloud-hypervisor/cloud-hypervisor/releases/tag/${version}";
> +    license = with licenses; [ asl20 bsd3 ];
> +    maintainers = with maintainers; [ offline ];
> +    platforms = [ "x86_64-linux" "aarch64-linux" ];

Ok I see this is failing on aarch64, i removed it from supported platforms, thanks!
