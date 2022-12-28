From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix vim deps
Date: Wed, 28 Dec 2022 16:17:56 +0000
Message-ID: <208117.rc1058454805@nixpkgs.nixlore.dev>
In-Reply-To: <208117.rc1058453851@nixpkgs.nixlore.dev>
References: <208117@nixpkgs.nixlore.dev> <208117.rc1058453851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208117#discussion_r1058454805
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -693,6 +693,10 @@ self: super: {
>      configurePhase = "cd vim";
>    });
>  
> + orgmode = super.orgmode.overrideAttrs (old: {

damn you have the eye ! thanks
