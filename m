From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nzyme: init at 1.1.1
Date: Tue, 19 Oct 2021 13:08:31 +0000
Message-ID: <141480.rc731847174@nixpkgs.nixlore.dev>
In-Reply-To: <141480.patch.7afe5467b68c@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev> <141480.patch.7afe5467b68c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480#discussion_r731847174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/nzyme/default.nix b/pkgs/servers/web-apps/nzyme/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    dontUnpack = true;
> +    inherit jre;
> +
> +    meta = {
> +        homepage = "https://www.nzyme.org/";
> +        description = "A program to detect attacks against wireless networks";
> +        license = lib.licenses.sspl;
> +        maintainers = with lib.maintainers; [ jakobu5 ];

```suggestion
    meta = with lib; {
        homepage = "https://www.nzyme.org/";
        description = "A program to detect attacks against wireless networks";
        license = licenses.sspl;
        maintainers = with maintainers; [ jakobu5 ];
```
