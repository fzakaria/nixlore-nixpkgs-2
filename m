From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polybar: 3.5.7 -> 3.6.1
Date: Wed, 13 Apr 2022 16:17:22 +0000
Message-ID: <162550.rc849668091@nixpkgs.nixlore.dev>
In-Reply-To: <162550.patch.3016d0aeb845@nixpkgs.nixlore.dev>
References: <162550@nixpkgs.nixlore.dev> <162550.patch.3016d0aeb845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162550#discussion_r849668091
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -364,6 +364,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>    - The RPC protocol version was bumped; all zrepl daemons in a setup must be updated and restarted before replication can resume.
>    - A bug involving encrypt-on-receive has been fixed. Read the [zrepl documentation](https://zrepl.github.io/configuration/sendrecvoptions.html#job-recv-options-placeholder) and check the output of `zfs get -r encryption,zrepl:placeholder PATH_TO_ROOTFS` on the receiver.
>  
> +- The `polybar` package has been updated from 3.5.7 to 3.6.2. See [the changelog](https://github.com/polybar/polybar/releases/tag/3.6.0) for more details.

```suggestion
- The `polybar` package has been updated from 3.5.7 to 3.6.2. See [the changelog](https://github.com/polybar/polybar/releases/tag/3.6.0) for more details.
  - Breaking changes include changes to escaping rules in configuration values, changes in behavior when encountering invalid tag names, and changes to inter-process-messaging (IPC).
```
