From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunatask: init at version 1.6.4
Date: Tue, 11 Apr 2023 15:28:34 +0000
Message-ID: <207997.rc1162993571@nixpkgs.nixlore.dev>
In-Reply-To: <207997.patch.36c8e5004689@nixpkgs.nixlore.dev>
References: <207997@nixpkgs.nixlore.dev> <207997.patch.36c8e5004689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207997#discussion_r1162993571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lunatask/default.nix b/pkgs/applications/misc/lunatask/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  meta = with lib; {
> +    description = "An all-in-one encrypted todo list, notebook, habit and mood tracker, pomodoro timer, and journaling app";
> +    longDescription = ''
> +      Lunatask is an all-in-one encrypted todo list, notebook, habit and mood tracker, pomodoro timer, and journaling app. It remembers stuff for you and keeps track of your mental health.
> +    '';
> +    homepage = "https://lunatask.app";
> +    downloadPage = "https://lunatask.app/download";
> +    license = licenses.unfree;

we should set meta.sourceProvenance
