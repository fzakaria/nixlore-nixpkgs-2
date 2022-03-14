From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince: add withGnome option (defaults to true on Linux)
Date: Mon, 14 Mar 2022 22:25:02 +0000
Message-ID: <164156.r909466142@nixpkgs.nixlore.dev>
In-Reply-To: <164156@nixpkgs.nixlore.dev>
References: <164156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164156#pullrequestreview-909466142
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Again, this is a niche request with trivial benefit, adding pointless complexity to already complex expression. And the other package expressions using `withGnome` flag are not really a good example – for most of them (e.g. the NetworkManager plug-ins), the option has little to do with GNOME.
