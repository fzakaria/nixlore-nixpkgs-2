From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] roc-toolkit: init at master
Date: Thu, 23 Sep 2021 14:25:46 +0000
Message-ID: <139054.rc714852490@nixpkgs.nixlore.dev>
In-Reply-To: <139054.rc714851899@nixpkgs.nixlore.dev>
References: <139054@nixpkgs.nixlore.dev> <139054.rc714851899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139054#discussion_r714852490
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/roc-toolkit/default.nix b/pkgs/applications/audio/roc-toolkit/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  nativeBuildInputs = [ scons python ragel gengetopt ];
> +  buildInputs = [ libuv libpulseaudio sox ];
> +
> +  src = fetchFromGitHub {
> +    owner = "roc-streaming";
> +    repo = "roc-toolkit";
> +    rev = "c89687330bfce6f4dce79826f7a235b581f2b49d";

> I have not had success compiling the latest tagged release which is v0.1.5 from
April 2020. Latest master, with last commit dated Jun 15, compiles
successfully however.
