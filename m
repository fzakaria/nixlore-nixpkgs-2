From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatfiles: init at 2020-06-16
Date: Sun, 21 Mar 2021 03:57:26 +0000
Message-ID: <90583.rc598216498@nixpkgs.nixlore.dev>
In-Reply-To: <90583.patch.25559f601b85@nixpkgs.nixlore.dev>
References: <90583@nixpkgs.nixlore.dev> <90583.patch.25559f601b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90583#discussion_r598216498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/whatfiles/default.nix b/pkgs/tools/misc/whatfiles/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    install -Dm755 bin/whatfiles $out/bin/whatfiles
> +  '';
> +
> +  meta = with lib; {
> +    description = "Log what files are accessed by any Linux process";
> +    homepage = "https://github.com/spieglt/whatfiles";
> +    maintainers = [ maintainers.matthiasbeyer ];
> +    license = licenses.gpl3;

gpl3Only or gpl3Plus?
