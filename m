From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrbk: Use sudo or doas based on configuration
Date: Tue, 20 Sep 2022 18:17:18 +0000
Message-ID: <191974.c1252738566@nixpkgs.nixlore.dev>
In-Reply-To: <191974@nixpkgs.nixlore.dev>
References: <191974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191974#issuecomment-1252738566
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It think using root directly would be fine too. Giving the btrbk user full access to the btrfs command basically means that it has write access to anything anyway, right?

Unless we can think of any concerns, I'll be happy to adjust the commit/pull-request on the weekend.
