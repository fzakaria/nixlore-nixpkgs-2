From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [CVSS 10.0] discourse: 2.7.8 -> 2.7.9
Date: Thu, 28 Oct 2021 03:37:22 +0000
Message-ID: <143275.c953474325@nixpkgs.nixlore.dev>
In-Reply-To: <143275@nixpkgs.nixlore.dev>
References: <143275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143275#issuecomment-953474325
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TredwellGit discourse.nixos.org is still hosted by Discourse, so it should be patched. This looks good to me. According to https://meta.discourse.org/tag/release-notes 2.7.9 is the latest stable release, tests are passing, and this CVE is particularly nasty with potential remote code execution, so I'll merge this. Thanks for updating.
