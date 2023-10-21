From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: 4.2 -> 4.3.1
Date: Sat, 21 Oct 2023 09:13:06 +0000
Message-ID: <258461.c1773727695@nixpkgs.nixlore.dev>
In-Reply-To: <258461@nixpkgs.nixlore.dev>
References: <258461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258461#issuecomment-1773727695
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the AirPlay 2 server. From the release notes:

> [NQPTP](https://github.com/mikebrady/nqptp) must also be updated, and it should be updated before updating Shairport Sync.
The Shared Memory Interface version of both Shairport Sync and NQPTP is now 10, i.e. smi10.

When updating this, also check for an nqptp update! In this case https://github.com/NixOS/nixpkgs/pull/262074

cc @ryantm
