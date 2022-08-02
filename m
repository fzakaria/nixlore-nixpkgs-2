From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudatoolkit_11_7: init at 11.7.0
Date: Tue, 02 Aug 2022 01:16:32 +0000
Message-ID: <179912.rc935030852@nixpkgs.nixlore.dev>
In-Reply-To: <179912.patch.a43d296d12cc@nixpkgs.nixlore.dev>
References: <179912@nixpkgs.nixlore.dev> <179912.patch.a43d296d12cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179912#discussion_r935030852
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/extension.nix b/pkgs/development/libraries/science/math/cudnn/extension.nix
> @@ -111,6 +111,7 @@ final: prev: let
>      "11.4" = "8.3.2";
>      "11.5" = "8.3.2";
>      "11.6" = "8.3.2";
> +    "11.7" = "8.3.2";

we should get around to upgrading cuDNN to 8.4.0 at some point, but that's not necessary for this PR...
