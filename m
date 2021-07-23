From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] interactsh: init at 0.0.3
Date: Fri, 23 Jul 2021 16:34:16 +0000
Message-ID: <131201.rc675693552@nixpkgs.nixlore.dev>
In-Reply-To: <131201.patch.f1bdc6bb1766@nixpkgs.nixlore.dev>
References: <131201@nixpkgs.nixlore.dev> <131201.patch.f1bdc6bb1766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131201#discussion_r675693552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/interactsh/default.nix b/pkgs/tools/misc/interactsh/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  # Test files are not part of the release tarball
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "An Out of bounds interaction gathering server and client library";
> +    longDescription = ''
> +      Interactsh is an Open-Source Solution for Out of band Data Extraction, A tool designed to detect bugs that cause external interactions, For example - Blind SQLi, Blind CMDi, SSRF, etc.

```suggestion
      Interactsh is an Open-Source Solution for Out of band Data Extraction,
      A tool designed to detect bugs that cause external interactions,
      For example - Blind SQLi, Blind CMDi, SSRF, etc.
```
