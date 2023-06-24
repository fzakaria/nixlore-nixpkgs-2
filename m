From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Licences: Add Sustainable Use License
Date: Sat, 24 Jun 2023 19:46:08 +0000
Message-ID: <239455.rc1240927943@nixpkgs.nixlore.dev>
In-Reply-To: <239455.rc1240446901@nixpkgs.nixlore.dev>
References: <239455@nixpkgs.nixlore.dev> <239455.rc1240446901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239455#discussion_r1240927943
X-GitHub-Login: hughobrien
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

I was using the `shortName` incorrectly, apologies for the back-and-forth. It builds now.

```shell
$ pwd; nix-build -A n8n
/data/nixpkgs
/nix/store/a5ggq3ydqg7l8x6aw46qgqgx6wmzvbwx-n8n-0.227.1
```
