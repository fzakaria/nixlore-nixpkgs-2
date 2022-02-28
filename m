From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libwbxml: init at 0.11.7
Date: Mon, 28 Feb 2022 04:10:14 +0000
Message-ID: <162075.rc815567730@nixpkgs.nixlore.dev>
In-Reply-To: <162075.patch.0ff86e21b27d@nixpkgs.nixlore.dev>
References: <162075@nixpkgs.nixlore.dev> <162075.patch.0ff86e21b27d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162075#discussion_r815567730
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7952,6 +7952,12 @@
>      githubId = 668926;
>      name = "Maximilian Güntner";
>    };
> +  mh = {

Please put the `maintainers/maintainer-list.nix` edit in a separate commit with commit message `maintainers: add mh`. (So there are exactly 2 commits in this PR).
