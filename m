From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Thu, 30 Jul 2020 11:51:22 +0000
Message-ID: <93584.rc462941877@nixpkgs.nixlore.dev>
In-Reply-To: <93584.rc462738115@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev> <93584.rc462738115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#discussion_r462941877
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -91,16 +91,6 @@ in {
>        '';
>      };
>  
> -    nginx.enable = mkOption {

I don't need it personally. We could also wait for someone to add it back ;). However it should get deprecated properly like here: https://github.com/NixOS/nixpkgs/blob/6eadc11005318fc4eef7da19898cff51689fb723/nixos/modules/tasks/network-interfaces.nix#L316
