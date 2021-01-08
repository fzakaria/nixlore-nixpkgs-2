From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] expenses: init at 0.2.1
Date: Fri, 08 Jan 2021 09:01:05 +0000
Message-ID: <108753.rc553819860@nixpkgs.nixlore.dev>
In-Reply-To: <108753.patch.1c2823207668@nixpkgs.nixlore.dev>
References: <108753@nixpkgs.nixlore.dev> <108753.patch.1c2823207668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108753#discussion_r553819860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/expenses/default.nix b/pkgs/applications/misc/expenses/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  buildFlagsArray = [
> +    "-ldflags=-X github.com/manojkarthick/expenses/cmd.Version=${version}"
> +  ];
> +
> +
> +  meta = with stdenv.lib; {
> +   description = "An interactive command line expense logger";
> +   license     = licenses.mit;

```suggestion
   license = licenses.mit;
```
