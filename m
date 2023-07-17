From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwru: init at 1.0.0
Date: Mon, 17 Jul 2023 11:50:25 +0000
Message-ID: <243638.rc1265235142@nixpkgs.nixlore.dev>
In-Reply-To: <243638.patch.48510f7b3c72@nixpkgs.nixlore.dev>
References: <243638@nixpkgs.nixlore.dev> <243638.patch.48510f7b3c72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243638#discussion_r1265235142
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pwru/default.nix b/pkgs/tools/networking/pwru/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +    mv vendor/github.com/cilium/ebpf/internal/cpu.go{.bak,}
> +  '';
> +
> +  ldflags = [
> +    "-w"
> +    "-s"
> +    "-linkmode=external"

Why is this needed? Upstream doesn't appear to use it
