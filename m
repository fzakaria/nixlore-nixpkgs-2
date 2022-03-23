From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Wed, 23 Mar 2022 04:50:03 +0000
Message-ID: <164712.rc832844415@nixpkgs.nixlore.dev>
In-Reply-To: <164712.rc832837630@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev> <164712.rc832837630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#discussion_r832844415
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/tts/tts.patch b/pkgs/tools/audio/tts/tts.patch
> @@ -0,0 +1,12 @@
> [...]
> +index e3871874..3e3a881f 100644
> +--- a/requirements.txt
> ++++ b/requirements.txt
> +@@ -21,7 +21,6 @@ umap-learn==0.5.1
> + pandas
> + # deps for training
> + matplotlib
> +-tensorboardX

I've checked tts with git grep but it does not use tensorboardX.
