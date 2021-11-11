From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sedutil: 1.15.1 -> 1.20.0
Date: Thu, 11 Nov 2021 16:20:50 +0000
Message-ID: <143979.rc747639465@nixpkgs.nixlore.dev>
In-Reply-To: <143979.patch.0182d4040348@nixpkgs.nixlore.dev>
References: <143979@nixpkgs.nixlore.dev> <143979.patch.0182d4040348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143979#discussion_r747639465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sedutil/default.nix b/pkgs/tools/security/sedutil/default.nix
> @@ -1,28 +1,34 @@
> [...]
> +    owner = "Drive-Trust-Alliance";
> +    repo = "sedutil";
> +    rev = version;
> +    sha256 = "sha256-NG/7aqe48ShHWW5hW8axYWV4+zX0dBE7Wy9q58l0S3E=";
>    };
>  
>    postPatch = ''
>      patchShebangs .

Would be nice if we could be more specific.
