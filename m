From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: add systemd configuration
Date: Thu, 15 Jun 2023 14:11:18 +0000
Message-ID: <231108.c1593146382@nixpkgs.nixlore.dev>
In-Reply-To: <231108@nixpkgs.nixlore.dev>
References: <231108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231108#issuecomment-1593146382
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated with:

- moved pinentry-program to /etc/gnupg/gpg-agent.conf
- removed the doc/examples stuff from gnupg

The later is needed for gnupg < 2.4.1, and it's been reverted to 2.4.0 in master.  Perhaps this should go in staging?
