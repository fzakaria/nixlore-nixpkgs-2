From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap.heirloom: init at 070715
Date: Tue, 30 May 2023 12:43:38 +0000
Message-ID: <234894.rc1210216963@nixpkgs.nixlore.dev>
In-Reply-To: <234894.patch.9d83529d7f1d@nixpkgs.nixlore.dev>
References: <234894@nixpkgs.nixlore.dev> <234894.patch.9d83529d7f1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234894#discussion_r1210216963
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -556,6 +561,11 @@ in mkLicense lset) ({
>      fullName = "Imlib2 License";
>    };
>  
> +  info-zip = {
> +    spdxId = "Info-ZIP";
> +    fullName = "Info-ZIP License";

```suggestion
    fullName = "Info-ZIP License";
    url = "http://www.info-zip.org/license.html";
```

Or `https://spdx.org/licenses/Info-ZIP.html`
