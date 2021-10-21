From: "Jakobu5" <Jakobu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nzyme: init at 1.1.1
Date: Thu, 21 Oct 2021 13:43:51 +0000
Message-ID: <141480.rc733692840@nixpkgs.nixlore.dev>
In-Reply-To: <141480.rc731847174@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev> <141480.rc731847174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480#discussion_r733692840
X-GitHub-Login: Jakobu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/nzyme/default.nix b/pkgs/servers/web-apps/nzyme/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    dontUnpack = true;
> +    inherit jre;
> +
> +    meta = {
> +        homepage = "https://www.nzyme.org/";
> +        description = "A program to detect attacks against wireless networks";
> +        license = lib.licenses.sspl;
> +        maintainers = with lib.maintainers; [ jakobu5 ];

done with 7afe546.
