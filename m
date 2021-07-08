From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] soundux: init at 0.2.7
Date: Thu, 08 Jul 2021 09:35:52 +0000
Message-ID: <129571.rc666032798@nixpkgs.nixlore.dev>
In-Reply-To: <129571.rc665721616@nixpkgs.nixlore.dev>
References: <129571@nixpkgs.nixlore.dev> <129571.rc665721616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129571#discussion_r666032798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pname = "soundux";
> +  version = "0.2.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "Soundux";
> +    repo = "Soundux";
> +    rev = version;
> +    fetchSubmodules = true;

It depends. If they are libs which can be packaged separate then they should be packaged. You can do that in this PR. If they are just a git repo with some files which are not used by anything else or don't really have a build system or are not indented to be packaged separate then not.
