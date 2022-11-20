From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] process-compose: init at 0.24.1
Date: Sun, 20 Nov 2022 23:32:03 +0000
Message-ID: <201877.rc1027374121@nixpkgs.nixlore.dev>
In-Reply-To: <201877.patch.030e5d815317@nixpkgs.nixlore.dev>
References: <201877@nixpkgs.nixlore.dev> <201877.patch.030e5d815317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201877#discussion_r1027374121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/process-compose/default.nix b/pkgs/applications/misc/process-compose/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A simple and flexible scheduler and orchestrator to manage non-containerized applications";
> +    homepage = "https://github.com/F1bonacc1/process-compose";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ thenonameguy ];
> +    mainProgram = "process-compose";

mainProgram defaults to pname and should not be repeated
