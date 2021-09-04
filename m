From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: init at 7.3.1 and 8.0.1
Date: Sat, 04 Sep 2021 17:41:06 +0000
Message-ID: <135789.c913011665@nixpkgs.nixlore.dev>
In-Reply-To: <135789@nixpkgs.nixlore.dev>
References: <135789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135789#issuecomment-913011665
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a wrapper around `requireFile` asking the user to download the deb file from NetAcad, the internet archive link saying that is slow, or somewhere else saying that the file must match the provided sha256 hash.
