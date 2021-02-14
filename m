From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formiko: init at 1.4.3
Date: Sun, 14 Feb 2021 20:04:00 +0000
Message-ID: <113141.rc575857292@nixpkgs.nixlore.dev>
In-Reply-To: <113141.patch.90f346ffc918@nixpkgs.nixlore.dev>
References: <113141@nixpkgs.nixlore.dev> <113141.patch.90f346ffc918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113141#discussion_r575857292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/formiko/default.nix b/pkgs/applications/editors/formiko/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  # Needs a display
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "reStructuredText editor and live previewer";
> +    homepage = "https://github.com/ondratu/formiko";
> +    license = licenses.bsd2; # May be wrong

```suggestion
    license = licenses.bsd3;
```

https://metadata.ftp-master.debian.org/changelogs//main/f/formiko/formiko_1.3.0-1_copyright
