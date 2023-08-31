From: "viktornordling" <viktornordling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmctl: init at 1.93.1
Date: Thu, 31 Aug 2023 02:58:52 +0000
Message-ID: <251953.rc1311038378@nixpkgs.nixlore.dev>
In-Reply-To: <251953.rc1308576403@nixpkgs.nixlore.dev>
References: <251953@nixpkgs.nixlore.dev> <251953.rc1308576403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251953#discussion_r1311038378
X-GitHub-Login: viktornordling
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

Sorry, I didn't realize I need to add myself there as well. Done.
