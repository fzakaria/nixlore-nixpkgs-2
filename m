From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pomodoro: init at 0.1.0
Date: Sat, 09 Apr 2022 21:44:51 +0000
Message-ID: <167569.rc846683639@nixpkgs.nixlore.dev>
In-Reply-To: <167569.patch.40b6251c318d@nixpkgs.nixlore.dev>
References: <167569@nixpkgs.nixlore.dev> <167569.patch.40b6251c318d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167569#discussion_r846683639
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pomodoro/default.nix b/pkgs/applications/misc/pomodoro/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "A simple CLI pomodoro timer using desktop notifications written in Rust";
> +    homepage = "https://github.com/SanderJSA/Pomodoro";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.wamserma ];
> +  };

```suggestion
  meta = with lib; {
    description = "A simple CLI pomodoro timer using desktop notifications written in Rust";
    homepage = "https://github.com/SanderJSA/Pomodoro";
    license = licenses.mit;
    maintainers = with maintainers; [ wamserma ];
  };
```
