From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-azure-login: init at 3.3.0
Date: Sat, 23 Jan 2021 22:09:06 +0000
Message-ID: <110634.rc563205488@nixpkgs.nixlore.dev>
In-Reply-To: <110634@nixpkgs.nixlore.dev>
References: <110634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110634#discussion_r563205488
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -444,11 +443,6 @@ let
>          # Run post install hook, if provided
>          runHook postInstall
>        '';
> -

Is this deletion intentional?
