From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gojsontoyaml: init at unstable-2020-06-02
Date: Thu, 26 Nov 2020 18:26:45 +0000
Message-ID: <102129.rc531181774@nixpkgs.nixlore.dev>
In-Reply-To: <102129.patch.6493ef3de303@nixpkgs.nixlore.dev>
References: <102129@nixpkgs.nixlore.dev> <102129.patch.6493ef3de303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102129#discussion_r531181774
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gojsontoyaml/default.nix b/pkgs/development/tools/gojsontoyaml/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  vendorSha256 = null;
> +
> +  meta = with stdenv.lib; {
> +    description = "Simply tool to convert json to yaml written in Go";
> +    homepage = "https://github.com/brancz/gojsontoyaml";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.bryanasdev000 ];
> +    platforms = platforms.linux;

```suggestion
```

No need to lock this to Linux, it should work anywhere Go works.
