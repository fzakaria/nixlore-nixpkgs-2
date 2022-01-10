From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/google-compute-config: fix module
Date: Mon, 10 Jan 2022 15:33:22 +0000
Message-ID: <144761.rc781298321@nixpkgs.nixlore.dev>
In-Reply-To: <144761.rc744116606@nixpkgs.nixlore.dev>
References: <144761@nixpkgs.nixlore.dev> <144761.rc744116606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144761#discussion_r781298321
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-compute-guest-agent/0001-oslogin-add-disable-toggle-in-conf-file.patch b/pkgs/tools/virtualization/google-compute-guest-agent/0001-oslogin-add-disable-toggle-in-conf-file.patch
> @@ -0,0 +1,40 @@
> [...]
> +Date: Fri, 5 Nov 2021 15:40:13 +0100
> +Subject: [PATCH] oslogin: add disable toggle in conf file
> +
> +The guest agent is trying to imperatively alter the sshd authorized
> +key config, inject some new NSS configuration, and update the PAM
> +config. This won't work on NixOS. We already have a "legacy" support
> +for the os-login feature that is more declarative, let's keep on using
> +that.

Checked this during comparing PRs, our configuration is up to date with one from `oslogin.go`.
