From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [RFC] types.listOf: actually validate the contents
Date: Mon, 11 Apr 2022 20:10:54 +0000
Message-ID: <168295.c1095518417@nixpkgs.nixlore.dev>
In-Reply-To: <168295@nixpkgs.nixlore.dev>
References: <168295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168295#issuecomment-1095518417
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so it turns out the validation _does_ work correctly here, the problem is with `toPretty` specifically exploding when passed `pkgs.rust` for ... whatever reason?
