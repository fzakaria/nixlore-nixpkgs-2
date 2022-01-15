From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox_decrypt: init at unstable-2021-12-29
Date: Sat, 15 Jan 2022 20:17:25 +0000
Message-ID: <154637.rc785348273@nixpkgs.nixlore.dev>
In-Reply-To: <154637.patch.c0da379c1c82@nixpkgs.nixlore.dev>
References: <154637@nixpkgs.nixlore.dev> <154637.patch.c0da379c1c82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154637#discussion_r785348273
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/firefox_decrypt/default.nix b/pkgs/tools/security/firefox_decrypt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    wrapPythonPrograms
> +  '';
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/unode/firefox_decrypt";
> +    description = "A tool to extract passwords from profiles of Mozilla Firefox and derivates.";

```suggestion
    description = "A tool to extract passwords from profiles of Mozilla Firefox and derivates";
```
No full stops in descriptions
