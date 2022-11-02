From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 02 Nov 2022 22:35:23 +0000
Message-ID: <192285.rc1012353674@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1012353674
X-GitHub-Login: SuperSandro2000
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

This could be made more convenient by adding a wrapper like nextcloud does.
