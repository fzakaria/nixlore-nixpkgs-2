From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg23: add variant for beta 2.3.3
Date: Thu, 28 Oct 2021 12:39:44 +0000
Message-ID: <121083.c953805220@nixpkgs.nixlore.dev>
In-Reply-To: <121083@nixpkgs.nixlore.dev>
References: <121083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121083#issuecomment-953805220
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated this PR to 2.3.3
    
- Updated "allow-import-of-previously-known-keys" patch from https://src.fedoraproject.org/rpms/gnupg2/blob/rawhide/f/gnupg-2.2.18-gpg-allow-import-of-previously-known-keys-even-without-UI.patch
- Removed "dirmngr-Only-use-SKS-pool-CA-for-SKS-pool" patch, as SKS is not used by default any more.

Tested OK:
- Decrypt/Sign with tpm2, yubikey, smart card
- Authentication via gpg-agent for tpm2, yubikey and smart card
- Keygen on smart card via `gpg --edit-card`

(@colemickens Woops, I pushed directly to your PR by mistake hope that's ok - was intending to do a PR on your checkout)
