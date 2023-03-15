From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ramfetch: init at 1.1.0
Date: Wed, 15 Mar 2023 10:01:05 +0000
Message-ID: <221289.rc1136805049@nixpkgs.nixlore.dev>
In-Reply-To: <221289.patch.00b01da53bd9@nixpkgs.nixlore.dev>
References: <221289@nixpkgs.nixlore.dev> <221289.patch.00b01da53bd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221289#discussion_r1136805049
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ramfetch/default.nix b/pkgs/tools/misc/ramfetch/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    description = "ramfetch is a \"fetch\" tool which displays memory info using /proc/meminfo";
> +    homepage = "https://codeberg.org/o69mar/ramfetch";
> +    platforms = platforms.linux;
> +    license = licenses.mit;
> +    maintainers = [ maintainers.markbeep ];
> +  };
> +
> +}

```suggestion
  };
}
```
