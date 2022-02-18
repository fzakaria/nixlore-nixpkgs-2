From: "swdunlop" <swdunlop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] nats-server: add patch for CVE-2022-24450
Date: Fri, 18 Feb 2022 03:19:06 +0000
Message-ID: <160521.c1043814529@nixpkgs.nixlore.dev>
In-Reply-To: <160521@nixpkgs.nixlore.dev>
References: <160521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160521#issuecomment-1043814529
X-GitHub-Login: swdunlop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you updated to 2.7.2 that has this covered, no need to path. Or am I missing something?

This patch is a backport to 21.11, fixing the CVE but not picking up any of the features from 2.7.  Seems like a good idea to me.
