From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpaw: init at 22.8.0
Date: Tue, 30 Aug 2022 20:54:38 +0000
Message-ID: <188948.rc958921221@nixpkgs.nixlore.dev>
In-Reply-To: <188948@nixpkgs.nixlore.dev>
References: <188948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188948#discussion_r958921221
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvdwxc/default.nix b/pkgs/development/libraries/libvdwxc/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  src = fetchFromGitLab  {
> +    owner = "libvdwxc";
> +    repo = pname;
> +    rev = "92f4910c6ac88e111db2fb3a518089d0510c53b0";
> +    sha256= "1c7pjrvifncbdyngs2bv185imxbcbq64nka8gshhp8n2ns6fids6";
> +  };
> +

```suggestion
  doCheck = true;
```

There isn't a lot here test-wise, but it's something.
