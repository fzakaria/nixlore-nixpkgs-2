From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redux: init at 1.2.2
Date: Mon, 24 Jan 2022 20:35:32 +0000
Message-ID: <156595.rc791130551@nixpkgs.nixlore.dev>
In-Reply-To: <156595.r861484864@nixpkgs.nixlore.dev>
References: <156595@nixpkgs.nixlore.dev> <156595.r861484864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156595#discussion_r791130551
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/redux/default.nix b/pkgs/applications/audio/redux/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +      $out/lib/vst2/RenoiseRedux.vst2/renoise_redux.so
> +  '';
> +
> +  meta = {
> +    description = "Sample-based instrument, with a powerful phrase sequencer";
> +    homepage = "https://www.renoise.com/products/redux";
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ ];

```suggestion
  meta = with lib; {
    description = "Sample-based instrument, with a powerful phrase sequencer";
    homepage = "https://www.renoise.com/products/redux";
    license = licenses.unfree;
    maintainers = with maintainers; [ ];
```
