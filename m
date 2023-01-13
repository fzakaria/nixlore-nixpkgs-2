From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Allow local builds when --target-host is used again
Date: Fri, 13 Jan 2023 09:34:13 +0000
Message-ID: <210382.rc1069143205@nixpkgs.nixlore.dev>
In-Reply-To: <210382.rc1068367953@nixpkgs.nixlore.dev>
References: <210382@nixpkgs.nixlore.dev> <210382.rc1068367953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210382#discussion_r1069143205
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -67,6 +67,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - In `mastodon` it is now necessary to specify location of file with `PostgreSQL` database password. In `services.mastodon.database.passwordFile` parameter default value `/var/lib/mastodon/secrets/db-password` has been changed to `null`.
>  
> +- The `--target-host` and `--build-host` options of `nixos-rebuild` don't treat the `localhost` value special anymore. The empty string must now be used to force a local deployment/build.

> It was true when I created my deployment script but since then [3d34fe9](https://github.com/NixOS/nixpkgs/commit/3d34fe9f2b55e29721fa0c0c8ad677c0bf064e3e) changed the `buildHost` default.

I see, this was changed before. I must have build my script afterwards, because I can't remember having this problem.

I updated the changelog with your suggested text, thanks.
