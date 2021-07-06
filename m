From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg23: add variant for beta 2.3.3
Date: Tue, 06 Jul 2021 12:29:01 +0000
Message-ID: <121083.c874716932@nixpkgs.nixlore.dev>
In-Reply-To: <121083@nixpkgs.nixlore.dev>
References: <121083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121083#issuecomment-874716932
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick overview of the patches:

1. [GnuPG-Bug-Id: 4593](https://dev.gnupg.org/T4593) marked as Wontfix
`0001-dirmngr-Only-use-SKS-pool-CA-for-SKS-pool.patch`
Is needed since we change the default keyserver to keys.openpgp.org

2. [GnuPG-Bug-id: 4393](https://dev.gnupg.org/T4393) marked as Wontfix
 relevant for refreshing keys from keys.openpgp.org
https://github.com/NixOS/nixpkgs/pull/80266
`tests-add-test-cases-for-import-without-uid.patch`
`allow-import-of-previously-known-keys-even-without-UI.patch` 
`accept-subkeys-with-a-good-revocation-but-no-self-sig.patch`

Ref: Patches in Debian experimental https://sources.debian.org/patches/gnupg2/2.3.1-1/
