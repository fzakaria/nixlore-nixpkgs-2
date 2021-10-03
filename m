From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] added Kodi elementum plugin(binary)
Date: Sun, 03 Oct 2021 15:53:12 +0000
Message-ID: <140386.rc720848171@nixpkgs.nixlore.dev>
In-Reply-To: <140386.patch.1b3f31f56ed1@nixpkgs.nixlore.dev>
References: <140386@nixpkgs.nixlore.dev> <140386.patch.1b3f31f56ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140386#discussion_r720848171
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/elementum/default.nix b/pkgs/applications/video/kodi-packages/elementum/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  propagatedBuildInputs = [
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://elementumorg.github.io/";
> +    description = "Elementum addon is an addon for Kodi, that manages your virtual library, syncs with your Trakt account .";
> +    license = licenses.gpl2;
> +    maintainers = teams.kodi.members;

I'm not sure anyone in this team could maintain this add-on if we have never used it. Are you willing to maintain it?
