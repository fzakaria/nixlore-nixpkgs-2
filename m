From: "NULLx76" <NULLx76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmctl: init at 1.93.1
Date: Tue, 29 Aug 2023 12:24:33 +0000
Message-ID: <251953.rc1308737897@nixpkgs.nixlore.dev>
In-Reply-To: <251953.rc1308576403@nixpkgs.nixlore.dev>
References: <251953@nixpkgs.nixlore.dev> <251953.rc1308576403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251953#discussion_r1308737897
X-GitHub-Login: NULLx76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/vmctl/default.nix b/pkgs/servers/monitoring/vmctl/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  subPackages = ["app/vmctl"];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/VictoriaMetrics/VictoriaMetrics/tree/master/app/vmctl";
> +    description = "VictoriaMetrics command-line tool";
> +    license = licenses.asl20;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [nullx76];

I think you might still also need to add yourself to here: https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix because I could not quickly find you
