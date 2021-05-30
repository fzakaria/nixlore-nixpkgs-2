From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus: version bump and allow overrides of unwrapped package
Date: Sun, 30 May 2021 10:00:21 +0000
Message-ID: <124906.rc642051428@nixpkgs.nixlore.dev>
In-Reply-To: <124906.rc642005390@nixpkgs.nixlore.dev>
References: <124906@nixpkgs.nixlore.dev> <124906.rc642005390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124906#discussion_r642051428
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/quartus.nix b/pkgs/applications/editors/quartus-prime/quartus.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  componentHashes = {
> +    "arria_lite" = "140jqnb97vrxx6398cpgpw35zrrx3z5kv1x5gr9is1xdbnf4fqhy";
> +    "cyclone" = "116kf69ryqcmlc2k8ra0v32jy7nrk7w4s5z3yll7h3c3r68xcsfr";
> +    "cyclone10lp" = "07wpgx9bap6rlr5bcmr9lpsxi3cy4yar4n3pxfghazclzqfi2cyl";
> +    "cyclonev" = "11baa9zpmmfkmyv33w1r57ipf490gnd3dpi2daripf38wld8lgak";
> +    "max" = "1zy2d42dqmn97fwmv4x6pmihh4m23jypv3nd830m1mj7jkjx9kcq";
> +    "max10" = "1hvi9cpcjgbih3l6nh8x1vsp0lky5ax85jb2yqmzla80n7dl9ahs";

No, they must be downloaded manually through the webpage, after creating an account and agreeing to various T&Cs. I could make one that you can point at a download folder, but it can't run automatically, so would be of limited use I think.
