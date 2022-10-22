From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: upgrade aarch64-linux default from 9 to 11
Date: Sat, 22 Oct 2022 21:43:08 +0000
Message-ID: <167726.c1287926711@nixpkgs.nixlore.dev>
In-Reply-To: <167726@nixpkgs.nixlore.dev>
References: <167726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167726#issuecomment-1287926711
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I was able to build `pkgs.icu` as store path `/nix/store/7w2jkljibv9z2jr0w8pszq4wmag7mh4p-icu4c-71.1` as above on my personal aarch64 machine, so progress is being made. The version did change though. I'll try later to build with GCC 11 with no bootstrap changes and see if it breaks again.

@Gaelan can you provide some context for the changes?
