From: "jmgilman" <jmgilman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.9-treq-22.2.0 fails to build on aarch64-darwin
Date: Sun, 19 Jun 2022 20:09:09 +0000
Message-ID: <178274.c1159802988@nixpkgs.nixlore.dev>
In-Reply-To: <178274@nixpkgs.nixlore.dev>
References: <178274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178274#issuecomment-1159802988
X-GitHub-Login: jmgilman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On which commit/version are you? pyopenssl should be marked broken on arch64-darwin.

Ah, you are correct. I was previously allowing pyopenssl to go through because a dependent package was actually building correctly. I had forgotten about that. Sorry for the confusion.
