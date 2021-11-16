From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] levant: init at 0.3.0
Date: Tue, 16 Nov 2021 19:24:52 +0000
Message-ID: <145548.rc750592566@nixpkgs.nixlore.dev>
In-Reply-To: <145548.rc748141901@nixpkgs.nixlore.dev>
References: <145548@nixpkgs.nixlore.dev> <145548.rc748141901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145548#discussion_r750592566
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

All consumers of it shouldn't set it, if it is the default value.
