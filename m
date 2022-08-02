From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmctl: 1.8.2 -> 1.9.1
Date: Tue, 02 Aug 2022 10:52:17 +0000
Message-ID: <183093.rc935414549@nixpkgs.nixlore.dev>
In-Reply-To: <183093.patch.4517d73a9eaa@nixpkgs.nixlore.dev>
References: <183093@nixpkgs.nixlore.dev> <183093.patch.4517d73a9eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183093#discussion_r935414549
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cmctl/default.nix b/pkgs/applications/networking/cluster/cmctl/default.nix
> @@ -2,37 +2,53 @@
> [...]
> +      ensures certificates remain valid and up to date, attempting to renew
> +      certificates at an appropriate time before expiry.
> +    '';
>      downloadPage = "https://github.com/cert-manager/cert-manager";
>      license = licenses.asl20;
>      homepage = "https://cert-manager.io/";
> -    maintainers = with maintainers; [ superherointj ];
> +    maintainers = with maintainers; [ superherointj joshvanl ];

```suggestion
    maintainers = with maintainers; [ joshvanl superherointj ];
```
Ideally we should follow alphabetical order on lists. (Same applies to other fields.)
