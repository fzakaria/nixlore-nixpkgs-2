From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Wed, 11 Oct 2023 17:34:11 +0000
Message-ID: <199705.rc1355446188@nixpkgs.nixlore.dev>
In-Reply-To: <199705.rc1355344988@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev> <199705.rc1355344988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#discussion_r1355446188
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -26,6 +26,8 @@
> 
>  [`sudo-rs`]: https://github.com/memorysafety/sudo-rs/
> 
> +- Users now default to a primary group named the same as the user, and with group id same as user id. Before it was "users" with group id 100 for normal users and "" (empty) for system users -- which meant system users required explicitly setting the primary group. This changes gives better control over permissions/file sharing and aligns NixOS with other distros like Ubuntu/Debian/Fedora/Arch Linux. For backward compatibility, normal users still default to group "users" when `system.stateVersion < 23.11`.

Thanks, I put it "in the middle" now.
