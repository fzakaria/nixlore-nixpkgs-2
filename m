From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: add dependencies of ReplayGain plugin
Date: Sat, 21 Oct 2023 07:24:17 +0000
Message-ID: <255222.rc1367683002@nixpkgs.nixlore.dev>
In-Reply-To: <255222.r1691207852@nixpkgs.nixlore.dev>
References: <255222@nixpkgs.nixlore.dev> <255222.r1691207852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255222#discussion_r1367683002
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
> @@ -6,6 +6,8 @@
>  , qt5
>  , enablePlayback ? true
>  , gst_all_1
> +, enableReplayGain ? false
> +, rsgain
>  }:

```suggestion
, gst_all_1

, enableReplayGain ? false
, rsgain
}:
```
