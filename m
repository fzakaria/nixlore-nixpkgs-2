From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] os-release: preserve fields from being excessively quoted
Date: Mon, 14 Mar 2022 13:25:53 +0000
Message-ID: <164068.c1066783445@nixpkgs.nixlore.dev>
In-Reply-To: <164068@nixpkgs.nixlore.dev>
References: <164068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164068#issuecomment-1066783445
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I'd still argue that these downstream consumers are broken, but to avoid pissing off too many people, please change this to look for non-alphanummeric in the values and then write them out un-quoted in that case.
