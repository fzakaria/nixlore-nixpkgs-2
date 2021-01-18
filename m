From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyewitness: init at v20201021.1
Date: Mon, 18 Jan 2021 00:31:22 +0000
Message-ID: <101893.rc559264135@nixpkgs.nixlore.dev>
In-Reply-To: <101893.patch.f95be690d278@nixpkgs.nixlore.dev>
References: <101893@nixpkgs.nixlore.dev> <101893.patch.f95be690d278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101893#discussion_r559264135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/eyewitness/default.nix b/pkgs/tools/security/eyewitness/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Headless process to take screenshots of websites, capture header info, identify default credentials if known";
> +    homepage = "https://github.com/FortyNorthSecurity/EyeWitness";
> +    maintainers = with maintainers; [ redvers ];
> +    platforms = platforms.linux;
> +    license = licenses.gpl3;

gpl3Plus or gpl3Only?
