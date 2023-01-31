From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Tue, 31 Jan 2023 11:44:36 +0000
Message-ID: <213256.rc1091812861@nixpkgs.nixlore.dev>
In-Reply-To: <213256.patch.0b5bde379b69@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev> <213256.patch.0b5bde379b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#discussion_r1091812861
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/manpages/nixos-option.8 b/nixos/doc/manual/manpages/nixos-option.8
> @@ -0,0 +1,99 @@
> [...]
> +.Sh OPTIONS
> +.Bl -tag -width indent
> +.It Fl r , -recursive
> +Print all the values at or below the specified path recursively.
> +.
> +.It Fl I Ar path
> +This option is passed to the underlying
> +.Ic nix-instantiate

Here a xref is better since the option is not explained at all.

```suggestion
.Xr nix-instantiate 1
```
