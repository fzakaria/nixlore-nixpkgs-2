From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount-mode: init at 2023-02-04
Date: Sun, 30 Apr 2023 14:21:00 +0000
Message-ID: <228942.rc1181239336@nixpkgs.nixlore.dev>
In-Reply-To: <228942.r1407118491@nixpkgs.nixlore.dev>
References: <228942@nixpkgs.nixlore.dev> <228942.r1407118491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228942#discussion_r1181239336
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/beancount-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/beancount-mode/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    hash = "sha256-nTEXJdPEPZpNm06uYvRxLuiOHmsiIgMLerd//dA0+KQ=";
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/beancount/beancount-mode";
> +    description = "Emacs major-mode to work with Beancount ledger files ";
> +    maintainers = with lib.maintainers; [polarmutex];
> +    license = lib.licenses.gpl3;

`gpl3` is deprecated, `gpl3Only` and `gpl3Plus` is preferred.

https://www.gnu.org/licenses/identify-licenses-clearly.html
