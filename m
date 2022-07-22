From: "majewsky" <majewsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] portunus: init at 1.1.0-beta.2, nixos/portunus: init
Date: Fri, 22 Jul 2022 15:14:11 +0000
Message-ID: <182382.rc927752097@nixpkgs.nixlore.dev>
In-Reply-To: <182382.rc927605187@nixpkgs.nixlore.dev>
References: <182382@nixpkgs.nixlore.dev> <182382.rc927605187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182382#discussion_r927752097
X-GitHub-Login: majewsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/portunus/default.nix b/pkgs/servers/portunus/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    mv $out/bin/{,portunus-}server
> +  '';
> +
> +  meta = with lib; {
> +    description = "Self-contained user/group management and authentication service";
> +    homepage = "https://github.com/majewsky/portunus";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ majewsky SuperSandro2000 ];

```nix
{
  email = "majewsky@gmx.net";
  github = "majewsky";
  githubId = 24696;
  name = "Stefan Majewsky";
}
```
