From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Tue, 19 Dec 2023 13:29:28 +0000
Message-ID: <251687.rc1431405385@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1431384692@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1431384692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1431405385
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -161,9 +160,6 @@ in {
>      })
>      (mkIf cfg.nginx.enable {
>        assertions = [
> -        { assertion = nginx.enable;

My bad, I only realized later that the `nginx.enable` is not the Boolean that `cfg.nginx.enable` here refers to. It was never unreachable, you're right.
