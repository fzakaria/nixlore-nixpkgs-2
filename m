From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.meson-python: run hook in postConfigure
Date: Sat, 14 Oct 2023 10:12:52 +0000
Message-ID: <260637.c1762785672@nixpkgs.nixlore.dev>
In-Reply-To: <260637@nixpkgs.nixlore.dev>
References: <260637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260637#issuecomment-1762785672
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar btw, this should probably support `mesonFlagsArray`, or things will get confusing.  I didn't do it here, because it probably also means implementing `pypaBuildFlagsArray`.
