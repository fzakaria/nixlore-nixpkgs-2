From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sat, 05 Nov 2022 01:22:43 +0000
Message-ID: <192285.rc1014543086@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1012353674@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1012353674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1014543086
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.md b/nixos/modules/services/web-apps/akkoma.md
> @@ -0,0 +1,267 @@
> [...]
> +## User management {#modules-services-akkoma-user-management}
> +
> +After the Akkoma service is running, the administration utility can be used to
> +[manage users](https://docs.akkoma.dev/stable/administration/CLI_tasks/user/). In particular an
> +administrative user can be created with
> +
> +```ShellSession
> +$ sudo -u akkoma pleroma_ctl user new <nickname> <email> --admin --moderator --password <password>

Done as requested.
