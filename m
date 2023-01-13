From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/java: add binfmt option
Date: Fri, 13 Jan 2023 18:52:16 +0000
Message-ID: <208414.r1248263925@nixpkgs.nixlore.dev>
In-Reply-To: <208414@nixpkgs.nixlore.dev>
References: <208414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208414#pullrequestreview-1248263925
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting addition to the java module! You could probably make it so that the `programs.java.binfmt` setting can be turned on independent of the `programs.java.enable` setting, but perhaps that could be confusing (even if both default to `false`)

I left a few questions below
