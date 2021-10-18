From: "hardselius" <hardselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steampipe: init at 0.8.5
Date: Mon, 18 Oct 2021 20:27:14 +0000
Message-ID: <141351.rc731291695@nixpkgs.nixlore.dev>
In-Reply-To: <141351.rc731053811@nixpkgs.nixlore.dev>
References: <141351@nixpkgs.nixlore.dev> <141351.rc731053811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141351#discussion_r731291695
X-GitHub-Login: hardselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/steampipe/default.nix b/pkgs/tools/misc/steampipe/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  postInstall = ''
> +    installShellCompletion --cmd steampipe \

Thanks! You were right on the directory part. The fix was slightly different but I figured it out.
