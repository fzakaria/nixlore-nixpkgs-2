From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oddjob: init at 0.34.7
Date: Wed, 03 Aug 2022 12:38:59 +0000
Message-ID: <181366.rc936612280@nixpkgs.nixlore.dev>
In-Reply-To: <181366.rc934035848@nixpkgs.nixlore.dev>
References: <181366@nixpkgs.nixlore.dev> <181366.rc934035848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181366#discussion_r936612280
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/oddjob/default.nix b/pkgs/os-specific/linux/oddjob/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  postConfigure = ''
> +    substituteInPlace src/oddjobd.c --replace "globals.selinux_enabled" "FALSE"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Odd Job Daemon";
> +    homepage = "https://pagure.io/oddjob";
> +    changelog = "https://pagure.io/oddjob/blob/master/f/ChangeLog";

Yes.
