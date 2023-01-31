From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Tue, 31 Jan 2023 12:06:12 +0000
Message-ID: <213256.rc1091833802@nixpkgs.nixlore.dev>
In-Reply-To: <213256.patch.0b5bde379b69@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev> <213256.patch.0b5bde379b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#discussion_r1091833802
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/manpages/nixos-rebuild.8 b/nixos/doc/manual/manpages/nixos-rebuild.8
> @@ -0,0 +1,454 @@
> [...]
> +.
> +.It Fl -specialisation Ar name , Fl c Ar name
> +Activates given specialisation; when not specified, switching and testing
> +will activate the base, unspecialised system.
> +.
> +.It Fl -build-host Ar host
> +Instead of building the new configuration locally, use the specified host
> +to perform the build. The host needs to be accessible with ssh, and must

```suggestion
to perform the build. The host needs to be accessible with
.Ic ssh Ns ,
and must
```
