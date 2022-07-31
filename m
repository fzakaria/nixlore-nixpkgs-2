From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oddjob: init at 0.34.7
Date: Sun, 31 Jul 2022 20:32:16 +0000
Message-ID: <181366.rc934035848@nixpkgs.nixlore.dev>
In-Reply-To: <181366.patch.1290ef8ea4bc@nixpkgs.nixlore.dev>
References: <181366@nixpkgs.nixlore.dev> <181366.patch.1290ef8ea4bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181366#discussion_r934035848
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

Could this be fixed to the tag of the version packaged instead of `master`?
