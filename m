From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] js8call: init at 2.2.0
Date: Tue, 21 Jun 2022 13:52:24 +0000
Message-ID: <178374.rc902649970@nixpkgs.nixlore.dev>
In-Reply-To: <178374.patch.5147a3e4c262@nixpkgs.nixlore.dev>
References: <178374@nixpkgs.nixlore.dev> <178374.patch.5147a3e4c262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178374#discussion_r902649970
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/js8call/default.nix b/pkgs/applications/radio/js8call/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  meta = with lib; {
> +    description = "Weak-signal keyboard messaging for amateur radio.";
> +    longDescription = ''
> +      JS8Call is software using the JS8 Digital Mode providing weak signal
> +      keyboard to keyboard messaging to Amateur Radio Operators.
> +    '';
> +    homepage = "http://js8call.com/";
> +    license = with licenses; [ gpl3 ];

```suggestion
    license = licenses.gpl3;
```
gpl3Plus or gpl3Only?
