From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alternative-toolbar: init at 0.20.3
Date: Wed, 28 Jun 2023 16:12:41 +0000
Message-ID: <238911.rc1245460389@nixpkgs.nixlore.dev>
In-Reply-To: <238911.patch.425380cc9429@nixpkgs.nixlore.dev>
References: <238911@nixpkgs.nixlore.dev> <238911.patch.425380cc9429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238911#discussion_r1245460389
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rhythmbox/extensions/alternative-toolbar/default.nix b/pkgs/applications/audio/rhythmbox/extensions/alternative-toolbar/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    '';
> +
> +    # # package needs more work done to integrate with rhythmbox:
> +    # # - not sure how to join the $out of this package with the main rhythmbox one or link the relevant things to the home folder.
> +    #
> +    # installPhase = ''
> +    # '';
> +}

```suggestion
  meta = with lib; {
    description = "A short description conforming to contributing guidelines";
    homepage = "https://link.to.project.homepage.or.github";
    license = licenses.mit; # should be a changed to the correct license
    maintainers = with maintainers; [ sammypanda ]; # you need to add yourself to the mainteiners file first
  };
}
```
