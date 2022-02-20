From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsoft-edge init at 98.0.1108.56
Date: Sun, 20 Feb 2022 19:08:02 +0000
Message-ID: <161064.rc810670382@nixpkgs.nixlore.dev>
In-Reply-To: <161064.patch.1574ea2719e7@nixpkgs.nixlore.dev>
References: <161064@nixpkgs.nixlore.dev> <161064.patch.1574ea2719e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161064#discussion_r810670382
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
> @@ -0,0 +1,187 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://www.microsoft.com/en-us/edge";
> +    description = "The web browser from Microsoft";
> +    license = licenses.unfree;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = [
> +      { name = "Azure Zanculmarktum"; email = "zanculmarktum@gmail.com"; }

this should go into maintainers/maintainer-list.nix in a seperate commit
