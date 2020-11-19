From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourceInputCompletionHook: init
Date: Thu, 19 Nov 2020 09:21:43 +0000
Message-ID: <104225.rc526708216@nixpkgs.nixlore.dev>
In-Reply-To: <104225.patch.409a3b39e94e@nixpkgs.nixlore.dev>
References: <104225@nixpkgs.nixlore.dev> <104225.patch.409a3b39e94e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104225#discussion_r526708216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/hooks/sourceInputCompletionHook/source-input-completion-hook.sh b/pkgs/shells/hooks/sourceInputCompletionHook/source-input-completion-hook.sh
> @@ -0,0 +1,40 @@
> [...]
> +            ;;
> +        zsh)
> +            completionPath=share/zsh/site-functions/
> +            ;;
> +        *)
> +            echo "$(basename $SHELL) is not supported for shell completion. Skipping."
> +            exit 0
> +    esac

```suggestion
            exit 0
            ;;
    esac
```
