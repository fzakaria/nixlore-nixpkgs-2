From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: stub out epub manuals
Date: Mon, 12 Jun 2023 15:41:33 +0000
Message-ID: <237237.rc1226869170@nixpkgs.nixlore.dev>
In-Reply-To: <237237.patch.c415521d6393@nixpkgs.nixlore.dev>
References: <237237@nixpkgs.nixlore.dev> <237237.patch.c415521d6393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237237#discussion_r1226869170
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -20,7 +20,33 @@ in pkgs.stdenv.mkDerivation {
> [...]
> +        <title>Temporarily unavailable</title>
> +        <para>
> +          The Nixpkgs manual is currently not available in ePub format,
> +          please use the <link xlink:href="https://nixos.org/nixpkgs/manual">HTML manual</link>
> +          instead.
> +        </para>
> +        <para>
> +          If you've used the ePub manual in the past and it has been useful to you, please

```suggestion
          The Nixpkgs manual is currently not available in EPUB format,
          please use the <link xlink:href="https://nixos.org/nixpkgs/manual">HTML manual</link>
          instead.
        </para>
        <para>
          If you've used the EPUB manual in the past and it has been useful to you, please
```
Apparently this is official spelling?
