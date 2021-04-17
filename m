From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] srt-live-server: init at 1.4.8
Date: Sat, 17 Apr 2021 16:14:21 +0000
Message-ID: <119606.rc615272808@nixpkgs.nixlore.dev>
In-Reply-To: <119606.patch.3b503eaf216e@nixpkgs.nixlore.dev>
References: <119606@nixpkgs.nixlore.dev> <119606.patch.3b503eaf216e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119606#discussion_r615272808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/srt-live-server/default.nix b/pkgs/applications/video/srt-live-server/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "0x48sxpgxznb1ymx8shw437pcgk76ka5rx0zhn9b3cyi9jlq1yld";
> +  };
> +
> +  patches = [
> +    # https://github.com/Edward-Wu/srt-live-server/pull/94
> +    ./fix-insecure-printfs.patch
> +  ];
> +  buildInputs = [ srt zlib ];

```suggestion
  ];

  buildInputs = [ srt zlib ];
```
