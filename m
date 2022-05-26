From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [Obsoleted] Pantheon: default to mutter 42
Date: Thu, 26 May 2022 04:48:56 +0000
Message-ID: <174279.rc882311614@nixpkgs.nixlore.dev>
In-Reply-To: <174279.rc882027182@nixpkgs.nixlore.dev>
References: <174279@nixpkgs.nixlore.dev> <174279.rc882027182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174279#discussion_r882311614
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/desktop/gala/default.nix b/pkgs/desktops/pantheon/desktop/gala/default.nix
> @@ -26,26 +25,19 @@
> [...]
> +  version = "6.3.2";
>  
>    src = fetchFromGitHub {
>      owner = "elementary";
>      repo = pname;
> -    rev = version;
> -    sha256 = "sha256-7RZt6gA3wyp1cxIWBYFK+fYFSZDbjHcwYa2snOmDw1Y=";
> +    rev = "14cdefed9d7638fb608c5fc774d03f13efd6a63f";

Yes for now. This PR is not ready for review before this get a release, this commit will get a fixup before I mark this ready for review.

I open this PR early only to prevent r-ryantm from spaming useless PRs for some switchboard plugs ([it works](https://r.ryantm.com/log/pantheon.switchboard-plug-mouse-touchpad/2022-05-25.log)) and later I decided also add updates for gala and wingpanel temporarily so people can at least test this.
