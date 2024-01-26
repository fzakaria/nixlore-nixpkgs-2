From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: add indication for the nix option
Date: Fri, 26 Jan 2024 12:15:59 +0000
Message-ID: <222403.rc1467588281@nixpkgs.nixlore.dev>
In-Reply-To: <222403.patch.c251abe9b45e@nixpkgs.nixlore.dev>
References: <222403@nixpkgs.nixlore.dev> <222403.patch.c251abe9b45e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222403#discussion_r1467588281
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -229,6 +229,12 @@ in stdenv.mkDerivation {
>  
>    meta = {
>      description = "PC emulator";
> +    longDescription = ''
> +      VirtualBox is a powerful x86 and AMD64/Intel64 virtualization product for enterprise as well as home use.

```suggestion
      VirtualBox is an x86 and AMD64/Intel64 virtualization product for enterprise and home use.
```

I'm sure this is from their content, but let's make it less subjective. Powerful is a pretty bankrupt term.
