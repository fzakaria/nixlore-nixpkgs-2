From: "almostnobody" <almostnobody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] added Kodi elementum plugin(binary)
Date: Sun, 03 Oct 2021 16:28:47 +0000
Message-ID: <140386.rc720852775@nixpkgs.nixlore.dev>
In-Reply-To: <140386.rc720848171@nixpkgs.nixlore.dev>
References: <140386@nixpkgs.nixlore.dev> <140386.rc720848171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140386#discussion_r720852775
X-GitHub-Login: almostnobody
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

sure i will maintain it, should've fixed before making a pull request, this is a leftover from me copy pasting the initial code for derivation.
