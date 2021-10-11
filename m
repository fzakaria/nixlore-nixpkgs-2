From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hushboard: init at 2021-03-17
Date: Mon, 11 Oct 2021 14:05:01 +0000
Message-ID: <140682.rc726149762@nixpkgs.nixlore.dev>
In-Reply-To: <140682.rc722866137@nixpkgs.nixlore.dev>
References: <140682@nixpkgs.nixlore.dev> <140682.rc722866137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140682#discussion_r726149762
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hushboard/default.nix b/pkgs/applications/audio/hushboard/default.nix
> @@ -0,0 +1,69 @@
> +{ lib
> +, buildPythonApplication
> +, fetchFromGitHub
> +, wrapGAppsHook

is it now correct? or do you mean I should leave wrapGAppsHook at the top too?
