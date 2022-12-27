From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuifimanager: init at 2.3.4
Date: Tue, 27 Dec 2022 21:19:59 +0000
Message-ID: <208023.rc1057919892@nixpkgs.nixlore.dev>
In-Reply-To: <208023.patch.0092b9bc72e7@nixpkgs.nixlore.dev>
References: <208023@nixpkgs.nixlore.dev> <208023.patch.0092b9bc72e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208023#discussion_r1057919892
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/tuifimanager/default.nix b/pkgs/applications/file-managers/tuifimanager/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "tuifimanager";
> +  version = "2.1.3";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    repo = pname;
> +    owner = "GiorgosXou";
> +    rev = "1470b7b7d95fbf05548bbd60c8dacfc7fe4e9407";

Git repo doesn't have tags so I need to specify a commit. This refers to the commit "v.2.1.3"
