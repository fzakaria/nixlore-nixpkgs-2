From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: 0.1.5 -> 0.2.0 with init of callaudiod and feedbackd
Date: Fri, 22 Jan 2021 00:32:00 +0000
Message-ID: <107681.rc562287611@nixpkgs.nixlore.dev>
In-Reply-To: <107681.patch.d44ccc878fa2@nixpkgs.nixlore.dev>
References: <107681@nixpkgs.nixlore.dev> <107681.patch.d44ccc878fa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107681#discussion_r562287611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  buildInputs = [
> +    glib
> +    gsound
> +    libgudev
> +    json-glib
> +  ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
