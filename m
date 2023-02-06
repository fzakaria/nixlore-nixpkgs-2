From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lsp-bridge: init at 20230104
Date: Mon, 06 Feb 2023 21:43:06 +0000
Message-ID: <209652.rc1097951736@nixpkgs.nixlore.dev>
In-Reply-To: <209652.patch.dd285ece26cf@nixpkgs.nixlore.dev>
References: <209652@nixpkgs.nixlore.dev> <209652.patch.dd285ece26cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209652#discussion_r1097951736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    substituteInPlace lsp-bridge.el --replace '(defcustom lsp-bridge-python-command (if (memq system-type '"'"'(cygwin windows-nt ms-dos)) "python.exe" "python3")' '(defcustom lsp-bridge-python-command "${python.interpreter}"'
> +  '';
> +
> +  meta = {
> +    description = "Fastest LSP client in Emacs.";
> +    longDescription = ''
> +        Using python's threading technology to build caches that bridge Emacs and LSP server.
> +      '';

```suggestion
    longDescription = ''
      Using python's threading technology to build caches that bridge Emacs and LSP server.
    '';
```
missing homepage and maintainer
