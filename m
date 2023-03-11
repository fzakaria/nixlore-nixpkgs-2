From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.lsp-bridge: init at 20230309.554
Date: Sat, 11 Mar 2023 19:03:32 +0000
Message-ID: <219993.rc1133134763@nixpkgs.nixlore.dev>
In-Reply-To: <219993.r1335923299@nixpkgs.nixlore.dev>
References: <219993@nixpkgs.nixlore.dev> <219993.r1335923299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219993#discussion_r1133134763
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/hardcode-python-dependencies.patch b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/hardcode-python-dependencies.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/lsp-bridge.el
> ++++ b/lsp-bridge.el
> +@@ -319,7 +319,7 @@ Setting this to nil or 0 will turn off the indicator."
> +   "Name of LSP-Bridge buffer."
> +   :type 'string)
> + 
> +-(defcustom lsp-bridge-python-command (if (memq system-type '(cygwin windows-nt ms-dos)) "python.exe" "python3")
> ++(defcustom lsp-bridge-python-command "@python@/bin/python"

```suggestion
+(defcustom lsp-bridge-python-command "@python@"
```
