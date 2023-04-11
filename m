From: "Pyxels" <Pyxels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kickoff: init at v0.7.0
Date: Tue, 11 Apr 2023 15:23:24 +0000
Message-ID: <223553.rc1162986521@nixpkgs.nixlore.dev>
In-Reply-To: <223553.rc1162959375@nixpkgs.nixlore.dev>
References: <223553@nixpkgs.nixlore.dev> <223553.rc1162959375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223553#discussion_r1162986521
X-GitHub-Login: Pyxels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kickoff/default.nix b/pkgs/applications/misc/kickoff/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    wrapProgram "$out/bin/kickoff" --prefix LD_LIBRARY_PATH : "${libPath}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Minimalistic program launcher";
> +    homepage = "https://github.com/j0ru/kickoff";
> +    license = licenses.gpl3Plus;
> +    mainProgram = "kickoff";

Ok I removed it. No worries. Thanks for taking the time!
