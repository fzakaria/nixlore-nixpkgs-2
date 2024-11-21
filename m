From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rabbitmq-java-client: out of date
Date: Thu, 21 Nov 2024 19:47:26 +0000
Message-ID: <169644.c2492123009@nixpkgs.nixlore.dev>
In-Reply-To: <169644@nixpkgs.nixlore.dev>
References: <169644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169644#issuecomment-2492123009
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't as simple as it appears. It now depends on a Python module; it is available in `rabbitmq-server`'s `src`, but it is not installed into that derivation.
