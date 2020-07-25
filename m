From: "Parasrah" <Parasrah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-task: init at 2.8.1
Date: Sat, 25 Jul 2020 07:01:08 +0000
Message-ID: <93619.rc460374852@nixpkgs.nixlore.dev>
In-Reply-To: <93619.rc460371629@nixpkgs.nixlore.dev>
References: <93619@nixpkgs.nixlore.dev> <93619.rc460371629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93619#discussion_r460374852
X-GitHub-Login: Parasrah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-task/default.nix b/pkgs/development/tools/go-task/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +      --replace 'version = "master"' 'version = "${version}"'
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage    = "https://taskfile.dev/";
> +    description = "A task runner / simpler Make alternative written in Go";
> +    license     = licenses.mit;
> +    platforms   = [ "x86_64-linux" ];

Good catch, I had that when it was originally pulling the linux tarball, fixed
