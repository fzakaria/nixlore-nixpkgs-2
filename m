From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwchem: init at 7.0.2
Date: Mon, 06 Feb 2023 15:15:10 +0000
Message-ID: <214930.rc1097518784@nixpkgs.nixlore.dev>
In-Reply-To: <214930.patch.0079d4327586@nixpkgs.nixlore.dev>
References: <214930@nixpkgs.nixlore.dev> <214930.patch.0079d4327586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214930#discussion_r1097518784
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/nwchem/default.nix b/pkgs/applications/science/chemistry/nwchem/default.nix
> @@ -0,0 +1,205 @@
> [...]
> +  passthru = { inherit mpi; };
> +
> +  meta = with lib; {
> +    description = "Open Source High-Performance Computational Chemistry";
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ sheepforce markuskowa ];
> +    homepage = "https://nwchemgit.github.io";
> +    license = {

That could now go into `lib/licenses.nix`. This license has an SPDX identifier: https://spdx.org/licenses/ECL-2.0.html
