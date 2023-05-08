From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coltrane: init at 4.1.1
Date: Mon, 08 May 2023 20:54:09 +0000
Message-ID: <220825.rc1187889497@nixpkgs.nixlore.dev>
In-Reply-To: <220825.patch.38325c8b4a88@nixpkgs.nixlore.dev>
References: <220825@nixpkgs.nixlore.dev> <220825.patch.38325c8b4a88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220825#discussion_r1187889497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coltrane/default.nix b/pkgs/applications/misc/coltrane/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/pedrozath/coltrane";
> +    description = "A music calculation library/CLI";
> +    longDescription = ''
> +      coltrane allows to search for Notes, Chords, Scales for
> +      guitar, bass, piano and ukelele
> +    '';
> +    license = licenses.mit;

meta.maintainers is missing here
