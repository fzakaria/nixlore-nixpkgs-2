From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eduvpn-client: init at 3.1.0
Date: Wed, 05 Apr 2023 20:51:10 +0000
Message-ID: <210180.c1498135839@nixpkgs.nixlore.dev>
In-Reply-To: <210180@nixpkgs.nixlore.dev>
References: <210180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210180#issuecomment-1498135839
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this pull request because a [new version](https://github.com/eduvpn/python-eduvpn-client/releases/tag/4.0.1) has been released that moved the core functionality into a [Go library](https://github.com/eduvpn/eduvpn-common). Python bindings can be generated for this library, but the packaging process now requires more effort and differs substantially from the current state. Therefore, it should be addressed in a future pull request.
