From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pyimpfuzzy: init at 0.5
Date: Wed, 21 Apr 2021 00:28:35 +0000
Message-ID: <120004.rc617121125@nixpkgs.nixlore.dev>
In-Reply-To: <120004.patch.42e6bf227edf@nixpkgs.nixlore.dev>
References: <120004@nixpkgs.nixlore.dev> <120004.patch.42e6bf227edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120004#discussion_r617121125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyimpfuzzy/default.nix b/pkgs/development/python-modules/pyimpfuzzy/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  propagatedBuildInputs = [
> +    pefile
> +  ];
> +
> +  meta = with lib; {
> +    description = "A Python module which calculates and compares the impfuzzy (import fuzzy hashing)";
> +    homepage = "https://github.com/JPCERTCC/impfuzzy";
> +    license = licenses.gpl2; # unclear about variant

~~Where is that mentioned? Their repo does not list any license which would mean it is unfree.~~

What so hard about using the default license name? ``the GNU General Public License version 2``

Thats gpl2Only.
