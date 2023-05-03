From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-note: remove
Date: Wed, 03 May 2023 15:22:31 +0000
Message-ID: <229691.rc1183842826@nixpkgs.nixlore.dev>
In-Reply-To: <229691.patch.68dabf2a1338@nixpkgs.nixlore.dev>
References: <229691@nixpkgs.nixlore.dev> <229691.patch.68dabf2a1338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229691#discussion_r1183842826
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1196,6 +1196,7 @@ mapAliases ({
>    packet-cli = metal-cli; # Added 2021-10-25
>    paperless = paperless-ngx; # Added 2021-06-06
>    paperless-ng = paperless-ngx; # Added 2022-04-11
> +  paper-note = throw "asls has been removed: abandoned by upstream"; # Added 2023-05-03

```suggestion
  paper-note = throw "paper-note has been removed: abandoned by upstream"; # Added 2023-05-03
```
