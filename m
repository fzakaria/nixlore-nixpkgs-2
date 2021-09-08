From: "oppiliappan" <oppiliappan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htmlq: init at 0.2.0
Date: Wed, 08 Sep 2021 05:27:34 +0000
Message-ID: <137064.c914928592@nixpkgs.nixlore.dev>
In-Reply-To: <137064@nixpkgs.nixlore.dev>
References: <137064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137064#issuecomment-914928592
X-GitHub-Login: oppiliappan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh looks like we ended up working on the same thing. Since you have already tested on darwin, I'd say we keep this over #137067. 

Would you mind adding `doCheck = false` since `htmlq` does not have tests at the moment?
