From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver: init at 9.0.0
Date: Tue, 23 Feb 2021 11:59:10 +0000
Message-ID: <114090.rc580977968@nixpkgs.nixlore.dev>
In-Reply-To: <114090.patch.c24218cdeb97@nixpkgs.nixlore.dev>
References: <114090@nixpkgs.nixlore.dev> <114090.patch.c24218cdeb97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114090#discussion_r580977968
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/trafficserver/default.nix b/pkgs/servers/trafficserver/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    make install
> +    mv $out /
> +  '';
> +
> +  meta = with lib; {
> +    description = "Traffic Server";
> +    homepage = "https://trafficserver.apache.org";
> +    license = with licenses; [ asl20 gpl2Only ];

```suggestion
    license = licenses.asl20;
```
I don't see GPL in https://github.com/apache/trafficserver/blob/9.0.0/LICENSE.
