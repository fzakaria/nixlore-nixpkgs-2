From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Tue, 31 Jan 2023 10:24:55 +0000
Message-ID: <213256.rc1091729074@nixpkgs.nixlore.dev>
In-Reply-To: <213256.patch.0b5bde379b69@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev> <213256.patch.0b5bde379b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#discussion_r1091729074
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/manpages/nixos-build-vms.8 b/nixos/doc/manual/manpages/nixos-build-vms.8
> @@ -0,0 +1,109 @@
> [...]
> +Do not create a
> +.Pa result
> +symlink.
> +.
> +.It Fl h , -help
> +Shows the usage of this command to the user.
> +.
> +.It Fl --option Ar name Va value

```suggestion
.It Fl -option Ar name Va value
```
