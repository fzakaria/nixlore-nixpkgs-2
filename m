From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: 3.6.15 -> 3.7.0
Date: Thu, 18 Mar 2021 16:04:21 +0000
Message-ID: <114192.c802049766@nixpkgs.nixlore.dev>
In-Reply-To: <114192@nixpkgs.nixlore.dev>
References: <114192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114192#issuecomment-802049766
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only noticed the PR today.  I had decided to skip 3.7.0 because of [a regression](https://gitlab.com/gnutls/gnutls/-/issues/1131); now I see that the recent 3.7.1 bump also fixes a low-severity security problem: 77cc22179b, so I included it in the merge.
