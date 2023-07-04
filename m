From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rotp: init at 1.04
Date: Tue, 04 Jul 2023 19:06:59 +0000
Message-ID: <213867.rc1252295478@nixpkgs.nixlore.dev>
In-Reply-To: <213867.rc1249567907@nixpkgs.nixlore.dev>
References: <213867@nixpkgs.nixlore.dev> <213867.rc1249567907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213867#discussion_r1252295478
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rotp/default.nix b/pkgs/games/rotp/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = ''Open-source modernization of the 1993 classic "Master of Orion", written in Java'';
> +    homepage = "https://www.remnantsoftheprecursors.com/";
> +    license = {
> +      fullName = "ROTP License";
> +      url = "https://github.com/rayfowler/rotp-public/blob/e3726fc22c2c44316306c50c79779e3da1c4c140/LICENSE";

> Isn't this just by-nc-nd 4.0, asl 2.0, gpl3?

Yeah, I think you're right. The only one that isn't obvious to me is the "Planet Generator" licence... and unfortunately the provided link doesn't work.

Let me know what the preferred course of action is here.
