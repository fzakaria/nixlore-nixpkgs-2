From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sigtop: init at 0.3.1
Date: Tue, 31 May 2022 23:56:19 +0000
Message-ID: <167497.rc886217584@nixpkgs.nixlore.dev>
In-Reply-To: <167497.patch.fe1ef16ea981@nixpkgs.nixlore.dev>
References: <167497@nixpkgs.nixlore.dev> <167497.patch.fe1ef16ea981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167497#discussion_r886217584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/sigtop/default.nix b/pkgs/tools/backup/sigtop/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    "PREFIX=\${out}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Utility to export messages, attachments and other data from Signal Desktop";
> +    license = licenses.isc;
> +    maintainers = with maintainers; [ fricklerhandwerk ];
> +  }

```suggestion
  };
```
