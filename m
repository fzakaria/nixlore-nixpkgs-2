From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] levant: init at 0.3.0
Date: Fri, 12 Nov 2021 10:30:30 +0000
Message-ID: <145548.rc748141901@nixpkgs.nixlore.dev>
In-Reply-To: <145548.patch.8ff58e5ccb9c@nixpkgs.nixlore.dev>
References: <145548@nixpkgs.nixlore.dev> <145548.patch.8ff58e5ccb9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145548#discussion_r748141901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/levant/default.nix b/pkgs/applications/networking/cluster/levant/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "An open source templating and deployment tool for HashiCorp Nomad jobs";
> +    homepage = "https://github.com/hashicorp/levant";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ max-niederman ];
> +    platforms = platforms.unix;

```suggestion
```
default of buildGoModule
