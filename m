From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dasher: 2018-04-03 -> unstable-2021-04-25
Date: Mon, 10 May 2021 16:50:02 +0000
Message-ID: <122470.rc629517165@nixpkgs.nixlore.dev>
In-Reply-To: <122470.patch.675c4123bb08@nixpkgs.nixlore.dev>
References: <122470@nixpkgs.nixlore.dev> <122470.patch.675c4123bb08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122470#discussion_r629517165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/dasher/default.nix b/pkgs/applications/accessibility/dasher/default.nix
> @@ -33,23 +46,26 @@ stdenv.mkDerivation {
> [...]
>    ] ++ lib.optional speechSupport speechd;
>  
>    meta = {
>      homepage = "http://www.inference.org.uk/dasher/";
>      description = "Information-efficient text-entry interface, driven by natural continuous pointing gestures";
>      license = lib.licenses.gpl2;
>      maintainers = [ lib.maintainers.Profpatsch ];
> +    mainProgram = pname;

```suggestion
```

mainProgram defaults to pname. Please do not add the default explicitly.
