From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dapr-cli: init at 0.9.0
Date: Thu, 06 Aug 2020 05:00:45 +0000
Message-ID: <94761.rc466147141@nixpkgs.nixlore.dev>
In-Reply-To: <94761.patch.cb3ba43e4305@nixpkgs.nixlore.dev>
References: <94761@nixpkgs.nixlore.dev> <94761.patch.cb3ba43e4305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94761#discussion_r466147141
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dapr/cli/default.nix b/pkgs/development/tools/dapr/cli/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  postInstall = ''
> +    mv $out/bin/cli $out/bin/dapr
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/humio/cli";
> +    description = "A CLI for managing and sending data to Humio";
> +    license = licenses.asl20;

```suggestion
    license = licenses.mit;
```
https://github.com/dapr/cli/blob/master/LICENSE
