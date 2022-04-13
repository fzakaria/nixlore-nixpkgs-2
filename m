From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pidgin` does not like `plugins` override via overlays
Date: Wed, 13 Apr 2022 07:46:22 +0000
Message-ID: <162061.c1097667628@nixpkgs.nixlore.dev>
In-Reply-To: <162061@nixpkgs.nixlore.dev>
References: <162061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162061#issuecomment-1097667628
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran ran face-first into this problem with the `pidgin-with-plugins` deprecation. Having a separate `-unwrapped` attribute makes sense, and fits with other wrapped packages (e.g. firefox).
