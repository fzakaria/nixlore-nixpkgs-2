From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-system-monitor: init at 5.9.32
Date: Fri, 21 Apr 2023 07:02:37 +0000
Message-ID: <225377.rc1173382527@nixpkgs.nixlore.dev>
In-Reply-To: <225377.patch.222cfb501b87@nixpkgs.nixlore.dev>
References: <225377@nixpkgs.nixlore.dev> <225377.patch.222cfb501b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225377#discussion_r1173382527
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/apps/deepin-system-monitor/default.nix b/pkgs/desktops/deepin/apps/deepin-system-monitor/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    owner = "linuxdeepin";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-jze5Pigk4edjojmpNNwaVVfcpk5Aed/S0y9YE0HdC0A";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace deepin-system-monitor-main/process/process_controller.cpp \

`substituteInPlace` accepts multiple replace flags.
