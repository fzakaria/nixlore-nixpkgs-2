From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: init at 0.4.1
Date: Mon, 17 Aug 2020 06:01:48 +0000
Message-ID: <95225.rc471247956@nixpkgs.nixlore.dev>
In-Reply-To: <95225.patch.5debc5776042@nixpkgs.nixlore.dev>
References: <95225@nixpkgs.nixlore.dev> <95225.patch.5debc5776042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95225#discussion_r471247956
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  meta = with lib; {
> +    description = "A Vulkan and OpenGL overlay for monitoring FPS, temperatures, CPU/GPU load and more";
> +    homepage = "https://github.com/flightlessmango/MangoHud";
> +    platforms = platforms.linux;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ zeratax ];
> +  };
> +}

Final newline missing. Best set up your editor to use our [editorconfig](https://github.com/NixOS/nixpkgs/blob/9ef63825d9698906209a20005628a5c8748edb97/.editorconfig#L10) automatically.
