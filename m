From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: fix cross-compilation
Date: Mon, 23 May 2022 04:12:57 +0000
Message-ID: <174049.c1134155662@nixpkgs.nixlore.dev>
In-Reply-To: <174049@nixpkgs.nixlore.dev>
References: <174049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174049#issuecomment-1134155662
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps conditionally on cross only?  I'm not too fond of the rebuild amount at this stage, if it improves basically nothing (on those rebuild platforms).
