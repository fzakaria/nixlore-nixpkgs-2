From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notepad-next: init at 0.5.1
Date: Mon, 09 May 2022 18:48:40 +0000
Message-ID: <169039.rc868322235@nixpkgs.nixlore.dev>
In-Reply-To: <169039.rc867500619@nixpkgs.nixlore.dev>
References: <169039@nixpkgs.nixlore.dev> <169039.rc867500619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169039#discussion_r868322235
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/notepad-next/default.nix b/pkgs/applications/editors/notepad-next/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  version = "0.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "dail8859";
> +    repo = "NotepadNext";
> +    rev = "v${version}";
> +    sha256 = "sha256-J7Ngt6YtAAZsza2lN0d1lX3T8gNJHp60sCwwaLMGBHQ=";
> +    fetchSubmodules = true;

Thanks for the help, I reported it upstream with reference to your comment and referenced the issue in the code for future updates/changes 👍🏻  https://github.com/dail8859/NotepadNext/issues/135
