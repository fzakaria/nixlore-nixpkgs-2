From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Elisp updates
Date: Sun, 11 Jun 2023 20:03:20 +0000
Message-ID: <237125.rc1225915030@nixpkgs.nixlore.dev>
In-Reply-To: <237125.patch.920266b83f3e@nixpkgs.nixlore.dev>
References: <237125@nixpkgs.nixlore.dev> <237125.patch.920266b83f3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237125#discussion_r1225915030
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix
> @@ -526,6 +526,21 @@
> [...]
> +        version = "0.4.0";
> +        src = fetchurl {
> +          url = "https://elpa.nongnu.org/nongnu/devil-0.4.0.tar";
> +          sha256 = "1j6qmp1dh3f2g3nxmr5lwbabrfid5kwnbcx5ddsynqkpiq5c866x";
> +        };
> +        packageRequires = [ emacs ];
> +        meta = {
> +          homepage = "https://elpa.gnu.org/packages/devil.html";

bug: 
```suggestion
          homepage = "https://elpa.nongnu.org/packages/devil.html";
```
