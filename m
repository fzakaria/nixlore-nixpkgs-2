From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/filesystems: mount-pstore.service improvements
Date: Mon, 26 Jul 2021 15:57:45 +0000
Message-ID: <124431.c886825576@nixpkgs.nixlore.dev>
In-Reply-To: <124431@nixpkgs.nixlore.dev>
References: <124431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124431#issuecomment-886825576
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, these virtual machines come without a pstore backend and the failure to activate all services is treated as an unsuccessful test, which makes sense - and so the failure is a much bigger issue than when a human can judge it to be correct or not. Considering other automated tools will probably relying on the absence of failures, adding some config to make this succeed seems inappropriate, since it would need to be replicated everywhere.
Though it is unfortunate that some people will not be noticeably alerted to a real failure of their backend this way, the cost of that seems smaller to me.
