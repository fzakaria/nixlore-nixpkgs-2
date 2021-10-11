From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.replay: init at 1.2.0
Date: Mon, 11 Oct 2021 20:50:10 +0000
Message-ID: <141065.rc726559949@nixpkgs.nixlore.dev>
In-Reply-To: <141065.patch.1885b92dfb45@nixpkgs.nixlore.dev>
References: <141065@nixpkgs.nixlore.dev> <141065.patch.1885b92dfb45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141065#discussion_r726559949
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/replay.nix b/pkgs/shells/fish/plugins/replay.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +buildFishPlugin rec {
> +  pname = "replay.fish";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jorgebucaran";
> +    repo = pname;

```suggestion
    repo = "replay.fish";
```
