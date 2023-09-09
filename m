From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimgo: init at 1.2.0 & module
Date: Sat, 09 Sep 2023 09:14:46 +0000
Message-ID: <253548.rc1320522940@nixpkgs.nixlore.dev>
In-Reply-To: <253548.patch.264cd9ebfa0d@nixpkgs.nixlore.dev>
References: <253548@nixpkgs.nixlore.dev> <253548.patch.264cd9ebfa0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253548#discussion_r1320522940
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimgo/package.nix b/pkgs/by-name/ri/rimgo/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +  vendorHash = "sha256-u5N7aI9RIQ3EmiyHv0qhMcKkvmpp+5G7xbzdQcbhybs=";
> +  meta = with lib; {
> +    description = ''
> +      An alternative frontend for Imgur
> +    '';
> +    platforms = platforms.unix;
> +    homepage = "https://codeberg.org/video-prize-ranch/rimgo";

```suggestion
    homepage = "https://codeberg.org/rimgo/rimgo";
```
The repository has been moved (this should also be changed in `fetchFromGitea` above).
