From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Licences: Add Sustainable Use License
Date: Sat, 24 Jun 2023 09:26:29 +0000
Message-ID: <239455.rc1240659054@nixpkgs.nixlore.dev>
In-Reply-To: <239455.rc1240446901@nixpkgs.nixlore.dev>
References: <239455@nixpkgs.nixlore.dev> <239455.rc1240446901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239455#discussion_r1240659054
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/n8n/default.nix b/pkgs/applications/networking/n8n/default.nix
> @@ -38,12 +38,6 @@ nodePackages.n8n.override {
> [...]
> -    license = {
> -      fullName = "Sustainable Use License";
> -      url = "https://github.com/n8n-io/n8n/blob/master/LICENSE.md";
> -      free = false;
> -      # only free to redistribute "for non-commercial purposes"
> -      redistributable = false;
> -    };
> +    license = lib.licences.sutainable;

It's not fixed.  Did you try evaluating n8n?  The license name still doesn't match what you put in licenses.nix.
