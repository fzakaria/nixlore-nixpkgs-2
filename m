From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: 2021.1.4 -> 2021.1.5 (and more)
Date: Sun, 24 Jan 2021 02:52:22 +0000
Message-ID: <110653.c766281165@nixpkgs.nixlore.dev>
In-Reply-To: <110653@nixpkgs.nixlore.dev>
References: <110653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110653#issuecomment-766281165
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fastapi fails thoroughly, because it relies on a feature removed from starlette in 0.14.1.

> UJSONResponse was removed (this change was intended to be included in 0.14.0). Please see the documentation for how to implement responses using custom JSON serialization - #1074.


https://github.com/encode/starlette/releases/tag/0.14.1
