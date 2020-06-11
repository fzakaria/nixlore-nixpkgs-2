From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 11 Jun 2020 17:17:50 +0000
Message-ID: <90058.c642820451@nixpkgs.nixlore.dev>
In-Reply-To: <90058@nixpkgs.nixlore.dev>
References: <90058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90058#issuecomment-642820451
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because I started [pre-building staging](https://hydra.nixos.org/eval/1592635) slightly before patchelf was pushed, so I used that commit.  Patchelf was merged yesterday (CommitDate: Wed Jun 10 10:13:09 2020 +0200).  EDIT: another reason for me was to avoid yet another slightly risky change in batch containing very important gnutls security fix (and also e.g. nss/firefox).
