From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomobile: init at 2020-06-22
Date: Mon, 12 Apr 2021 15:37:58 +0000
Message-ID: <116747.c817913874@nixpkgs.nixlore.dev>
In-Reply-To: <116747@nixpkgs.nixlore.dev>
References: <116747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116747#issuecomment-817913874
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that setting `GOPATH` in the wrapper is a bad idea, because if someone wants to provide their own value by extending `GOPATH` it will not work due to the wrapper, so I'll have to drop that.
