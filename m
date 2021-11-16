From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] synology-drive: init at 3.0.1-12674
Date: Tue, 16 Nov 2021 12:41:53 +0000
Message-ID: <141977.rc750231985@nixpkgs.nixlore.dev>
In-Reply-To: <141977.patch.fbe969c6c246@nixpkgs.nixlore.dev>
References: <141977@nixpkgs.nixlore.dev> <141977.patch.fbe969c6c246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141977#discussion_r750231985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/synology-drive/default.nix b/pkgs/applications/networking/synology-drive/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    substituteInPlace $out/bin/synology-drive --replace /opt $out/opt
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.synology.com/";
> +    description = "Synchronize files between client and Synology NAS.";
> +    longDescription =
> +      "Drive for PC, the desktop utility of the DSM add-on package, Drive, allows you to sync and share files owned by you or shared by others between a centralized Synology NAS and multiple client computers.";

```suggestion
    longDescription = ''
      Drive for PC, the desktop utility of the DSM add-on package.
      Drive, allows you to sync and share files owned by you or shared by others between a centralized Synology NAS and multiple client computers.
    '';
```
