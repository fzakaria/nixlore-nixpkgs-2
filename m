From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imlib2: 1.7.5 -> 1.8.1
Date: Sat, 09 Apr 2022 13:52:39 +0000
Message-ID: <166452.c1094036343@nixpkgs.nixlore.dev>
In-Reply-To: <166452@nixpkgs.nixlore.dev>
References: <166452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166452#issuecomment-1094036343
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg seems to fail because it cannot evaluate `passthru.tests` on Darwin. I don't understand, there are no passthru tests defined.
