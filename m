From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trse: init at 0.13.337
Date: Wed, 26 Jan 2022 15:47:55 +0000
Message-ID: <156846.rc792777850@nixpkgs.nixlore.dev>
In-Reply-To: <156846.patch.b876d9a96806@nixpkgs.nixlore.dev>
References: <156846@nixpkgs.nixlore.dev> <156846.patch.b876d9a96806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156846#discussion_r792777850
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/trse/default.nix b/pkgs/applications/editors/trse/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +      resource editor) intended for developing games/demos for 8/16-bit lines
> +      of computers.
> +    '';
> +    homepage = "https://lemonspawn.com/turbo-rascal-syntax-error-expected-but-begin/";
> +    license = lib.licenses.gpl3;
> +    maintainers = [ lib.maintainers.evenbrenden ];
> +    platforms = [ "x86_64-linux" ];
> +  };

```suggestion
  meta = with lib; {
    description = "Turbo Rascal Syntax Error";
    longDescription = ''
      TRSE (or its full original name "Turbo Rascal Syntax error, ";" expected
      but "BEGIN") is a complete suite (IDE, compiler, programming language and
      resource editor) intended for developing games/demos for 8/16-bit lines
      of computers.
    '';
    homepage = "https://lemonspawn.com/turbo-rascal-syntax-error-expected-but-begin/";
    license = licenses.gpl3;
    maintainers = with maintainers; [ evenbrenden ];
    platforms = [ "x86_64-linux" ];
  };
```
