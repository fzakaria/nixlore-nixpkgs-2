From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: remove systemd option incompatible with nodejs
Date: Mon, 27 Sep 2021 16:51:24 +0000
Message-ID: <139632.rc716873554@nixpkgs.nixlore.dev>
In-Reply-To: <139632.rc716859897@nixpkgs.nixlore.dev>
References: <139632@nixpkgs.nixlore.dev> <139632.rc716859897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139632#discussion_r716873554
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -66,7 +66,6 @@ in
>          RestrictNamespaces = "yes";
>          RestrictRealtime = "yes";
>          RestrictSUIDSGID = "yes";

Done, thanks, yes - better to be explicit.
