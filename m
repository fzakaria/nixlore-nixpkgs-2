From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow '-p' option to be customized in fetchpatch
Date: Sat, 01 Apr 2023 21:03:54 +0000
Message-ID: <224259.c1493121013@nixpkgs.nixlore.dev>
In-Reply-To: <224259@nixpkgs.nixlore.dev>
References: <224259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224259#issuecomment-1493121013
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so i take that setting `stripLen` is not sufficient? (`lsdiff` takes this into account but adds new prefixes that are later removed by `filterdiff`, it does look like this should be sufficient)
