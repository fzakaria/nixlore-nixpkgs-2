From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] python3Packages.crccheck: 0.6 -> 1.0
Date: Mon, 18 Jan 2021 13:24:44 +0000
Message-ID: <99446.rc559564339@nixpkgs.nixlore.dev>
In-Reply-To: <99446.patch.77ab38b22e1d@nixpkgs.nixlore.dev>
References: <99446@nixpkgs.nixlore.dev> <99446.patch.77ab38b22e1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99446#discussion_r559564339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crccheck/default.nix b/pkgs/development/python-modules/crccheck/default.nix
> @@ -1,18 +1,19 @@
> [...]
> -    sha256 = "0ckymm6s5kw08i1j35fy2cfha1hyq94pq1kc66brb552qgjs91jn";
> -    extension = "zip";
> +    sha256 = "1ay9lgy80j7lklm07iw2wq7giwnv9fbv50mncblqlc39y322vi0p";
>    };
>  
> +  disabled = !isPy3k;
> +
>    meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
