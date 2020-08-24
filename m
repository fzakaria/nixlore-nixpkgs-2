From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-o: add NixOS test via critest
Date: Mon, 24 Aug 2020 00:13:17 +0000
Message-ID: <96096.c678844738@nixpkgs.nixlore.dev>
In-Reply-To: <96096@nixpkgs.nixlore.dev>
References: <96096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96096#issuecomment-678844738
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume it is not possible to have network access in the tests, right? Most of the tests required this.

We could probably use skopeo to sideload containers so we can do something like the podman test but I think this is fine for now.
