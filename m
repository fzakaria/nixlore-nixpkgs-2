From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: init at 41.5.0.18815
Date: Tue, 01 Jun 2021 17:29:05 +0000
Message-ID: <122796.rc643342830@nixpkgs.nixlore.dev>
In-Reply-To: <122796.rc643112050@nixpkgs.nixlore.dev>
References: <122796@nixpkgs.nixlore.dev> <122796.rc643112050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122796#discussion_r643342830
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webex/default.nix b/pkgs/applications/networking/instant-messengers/webex/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +    substitute $out/opt/Webex/bin/webex.desktop $out/share/applications/webex.desktop \
> +      --replace /opt/Webex/bin/ $out/opt/Webex/bin/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    license = licenses.unfree;

```suggestion
    license = licenses.unfree;
    homepage = "https://www.webex.com";
    downloadPage = "https://www.webex.com/downloads.html";
```
