From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.stanza: init 1.3.0
Date: Sun, 31 Oct 2021 21:45:43 +0000
Message-ID: <143679.rc739880411@nixpkgs.nixlore.dev>
In-Reply-To: <143679.patch.aa6463cae654@nixpkgs.nixlore.dev>
References: <143679@nixpkgs.nixlore.dev> <143679.patch.aa6463cae654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143679#discussion_r739880411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stanza/default.nix b/pkgs/development/python-modules/stanza/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = with lib; {
> +    description = "Official Stanford NLP Python Library for Many Human Languages";
> +    homepage = "https://github.com/stanfordnlp/stanza/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ riotbib ];
> +  };
> +
> +}

```suggestion
  };
}
```
