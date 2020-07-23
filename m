From: "Parasrah" <Parasrah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-task: init at 2.8.1
Date: Thu, 23 Jul 2020 00:50:52 +0000
Message-ID: <93619.rc459162037@nixpkgs.nixlore.dev>
In-Reply-To: <93619.rc458599802@nixpkgs.nixlore.dev>
References: <93619@nixpkgs.nixlore.dev> <93619.rc458599802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93619#discussion_r459162037
X-GitHub-Login: Parasrah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-task/default.nix b/pkgs/development/tools/go-task/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage    = "https://taskfile.dev/";
> +    description = "A task runner / simpler Make alternative written in Go";
> +    license     = stdenv.lib.licenses.mit;
> +    platforms   = [ "x86_64-linux" ];
> +    maintainers = [ stdenv.lib.maintainers.parasrah ];

done :+1:
