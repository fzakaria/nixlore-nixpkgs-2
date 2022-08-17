From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.perf: apply upstream patch for binutils-2.39
Date: Wed, 17 Aug 2022 05:52:13 +0000
Message-ID: <186318.rc947477968@nixpkgs.nixlore.dev>
In-Reply-To: <186318.rc947293455@nixpkgs.nixlore.dev>
References: <186318@nixpkgs.nixlore.dev> <186318.rc947293455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186318#discussion_r947477968
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/perf.nix b/pkgs/os-specific/linux/kernel/perf.nix
> @@ -15,6 +15,13 @@ stdenv.mkDerivation {
>  
>    inherit (kernel) src;

> I don't understand this assert. It does not mention binutils version in the constraints. Where does that requirement come from?

I [suggested](https://github.com/NixOS/nixpkgs/pull/185297#issuecomment-1217225919) in #185297, which bumps the binutils version to 2.39, that you include this change in that PR.

Github won't let me put the \`\`\`suggest in that PR.  Apparently I can only \`\`\`suggest changes within three lines of something the PR already touches.  So I have to do it here and mention it over there.
