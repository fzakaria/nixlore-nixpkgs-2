From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] java-language-server: init at 0.2.38
Date: Thu, 05 Aug 2021 14:35:21 +0000
Message-ID: <131262.rc683513658@nixpkgs.nixlore.dev>
In-Reply-To: <131262.patch.2335fff33bf3@nixpkgs.nixlore.dev>
References: <131262@nixpkgs.nixlore.dev> <131262.patch.2335fff33bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131262#discussion_r683513658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/java-language-server/default.nix b/pkgs/development/tools/java/java-language-server/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Java language server based on v3.0 of the protocol and implemented using the Java compiler API";
> +    homepage = "https://github.com/georgewfraser/java-language-server";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ hqurve ];
> +    platforms = concatLists (with platforms; [ linux darwin windows ]);

```suggestion
    platforms = platforms.all;
```
