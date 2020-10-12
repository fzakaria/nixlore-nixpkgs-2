From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-xmpp-alerts: 0.4.2 -> 0.5.1; apply RFC 42
Date: Mon, 12 Oct 2020 00:19:42 +0000
Message-ID: <100274.rc502986637@nixpkgs.nixlore.dev>
In-Reply-To: <100274.patch.41f448f2fcdd@nixpkgs.nixlore.dev>
References: <100274@nixpkgs.nixlore.dev> <100274.patch.41f448f2fcdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100274#discussion_r502986637
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/xmpp-alerts.nix b/pkgs/servers/monitoring/prometheus/xmpp-alerts.nix
> @@ -2,16 +2,16 @@
>  
>  pythonPackages.buildPythonApplication rec {
>    pname = "prometheus-xmpp-alerts";
> -  version = "0.4.2";
> +  version = "0.4.2+git";

From the traceback this looks alot like an upstream issue, so the proper course of action would be to report it upstream and have them make a new release.

In the meantime we could apply a patch to fix the situation if you can identify one.
