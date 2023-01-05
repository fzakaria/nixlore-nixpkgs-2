From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] russ: init at unstable-2022-11-19
Date: Thu, 05 Jan 2023 08:23:22 +0000
Message-ID: <205478.rc1062212864@nixpkgs.nixlore.dev>
In-Reply-To: <205478.rc1060765556@nixpkgs.nixlore.dev>
References: <205478@nixpkgs.nixlore.dev> <205478.rc1060765556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205478#discussion_r1062212864
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/russ/default.nix b/pkgs/applications/networking/feedreaders/russ/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "TUI RSS reader with vim-like controls and a local-first, offline-first focus";
> +    homepage = "https://github.com/ckampfe/russ";
> +    changelog = "https://github.com/ckampfe/russ/blob/master/CHANGELOG.md";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ ];

I lost interest in supporting this awaiting a review. I switched to the more common Newsboat.
