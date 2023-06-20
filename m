From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riffdiff: init at 2.23.3
Date: Tue, 20 Jun 2023 15:19:30 +0000
Message-ID: <238696.rc1235430732@nixpkgs.nixlore.dev>
In-Reply-To: <238696.patch.3113ac359f3b@nixpkgs.nixlore.dev>
References: <238696@nixpkgs.nixlore.dev> <238696.patch.3113ac359f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238696#discussion_r1235430732
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/riffdiff/default.nix b/pkgs/tools/text/riffdiff/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  cargoHash = "sha256-xHdlU9YXvEvfspDntLLgWr/knAfjMmiWK9JCV9wtIIE=";
> +
> +  meta = with lib; {
> +    description = "A diff filter highlighting which line parts have changed";
> +    homepage = "https://github.com/walles/riff";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ johnpyp ];
> +  };

```suggestion
    mainProgram = "riff";
  };
```
