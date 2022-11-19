From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnc: init at 0.4
Date: Sat, 19 Nov 2022 12:02:50 +0000
Message-ID: <201850.rc1027081487@nixpkgs.nixlore.dev>
In-Reply-To: <201850.patch.12211ababf25@nixpkgs.nixlore.dev>
References: <201850@nixpkgs.nixlore.dev> <201850.patch.12211ababf25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201850#discussion_r1027081487
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mnc/default.nix b/pkgs/tools/misc/mnc/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "~anjan";
> +    repo = "mnc";
> +    rev = version;
> +    sha256 = "sha256-S7MBIxuYI+cc8OMQULt7VS7ouPqhq0Jk+rz6E5GyKac=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Opens the user's crontab and echos the time when the next cronjob will be ran.";

```suggestion
    description = "Opens the user's crontab and echos the time when the next cronjob will be ran";
```
