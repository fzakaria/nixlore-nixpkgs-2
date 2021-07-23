From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: remove phases
Date: Fri, 23 Jul 2021 21:14:15 +0000
Message-ID: <131106.c885917215@nixpkgs.nixlore.dev>
In-Reply-To: <131106@nixpkgs.nixlore.dev>
References: <131106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131106#issuecomment-885917215
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They should _default_ to `true` in order to keep the current behavior. If there are configure scripts or Makefiles in the source tree, they most likely shouldn't be used, since that's not how Discourse plugins are fetched and installed, normally; if they exist, they're probably only there as a convenience to the developer and should be ignored.
