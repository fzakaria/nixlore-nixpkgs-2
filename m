From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bit: init at 0.5.11
Date: Mon, 12 Oct 2020 16:43:27 +0000
Message-ID: <100340.rc503414339@nixpkgs.nixlore.dev>
In-Reply-To: <100340.patch.2fc169ab72fc@nixpkgs.nixlore.dev>
References: <100340@nixpkgs.nixlore.dev> <100340.patch.2fc169ab72fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100340#discussion_r503414339
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/bit/default.nix b/pkgs/applications/version-management/bit/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "1rdi6wsr5w64gvqkdysxrxfjxi3xbwigy3sk8wsx9zp4fql9xnw1";
> +  };
> +
> +  subPackages = [ "." ];
> +
> +  vendorSha256 = "16c1mcvz3z17pixp904hazivx2n7y592nlx3ndnyajk7ljmnwfzy";
> +
> +  meta = with lib; {

Should be wrapped with `git` in `$PATH`, per: https://github.com/chriswalz/bit#using-go-harder-way-to-install
