From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logrotate: allow hourly frequency
Date: Wed, 08 Sep 2021 08:54:19 +0000
Message-ID: <136630.rc704192080@nixpkgs.nixlore.dev>
In-Reply-To: <136630.patch.27b571067e51@nixpkgs.nixlore.dev>
References: <136630@nixpkgs.nixlore.dev> <136630.patch.27b571067e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136630#discussion_r704192080
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -155,7 +155,7 @@ in
>      systemd.services.logrotate = {
>        description = "Logrotate Service";
>        wantedBy = [ "multi-user.target" ];
> -      startAt = "*-*-* *:05:00";

Wait, why doesn't this use the configured frequency?
