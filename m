From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jenkinsSlave: install java
Date: Fri, 01 Apr 2022 05:41:05 +0000
Message-ID: <166473.rc840249174@nixpkgs.nixlore.dev>
In-Reply-To: <166473.patch.b693910d65ee@nixpkgs.nixlore.dev>
References: <166473@nixpkgs.nixlore.dev> <166473.patch.b693910d65ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166473#discussion_r840249174
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/jenkins/slave.nix b/nixos/modules/services/continuous-integration/jenkins/slave.nix
> @@ -46,6 +46,15 @@ in {
>            this is the home of the "jenkins" user.
>          '';
>        };
> +
> +      javaVersion = mkOption {

Bikeshed: name it javaPackage instead?
