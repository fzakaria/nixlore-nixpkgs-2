From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autosuspend: init at 4.0.0
Date: Mon, 04 Oct 2021 23:21:28 +0000
Message-ID: <140532.rc721781307@nixpkgs.nixlore.dev>
In-Reply-To: <140532.patch.9e7be48e4018@nixpkgs.nixlore.dev>
References: <140532@nixpkgs.nixlore.dev> <140532.patch.9e7be48e4018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140532#discussion_r721781307
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/autosuspend/default.nix b/pkgs/os-specific/linux/autosuspend/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  # Disable tests that need root
> +  disabledTests = [ "test_smoke" "test_multiple_sessions" ];
> +
> +  doCheck = true;
> +
> +  meta = with lib ; {
> +    description = "periodically suspends a system on inactivity and wakes it up again automatically in case it is needed";

```suggestion
    description = "Periodically suspends a system on inactivity and wakes it up again automatically in case it is needed";
```
