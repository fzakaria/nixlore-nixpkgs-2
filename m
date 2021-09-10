From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rabbitmq: add manager plugin option
Date: Fri, 10 Sep 2021 12:37:39 +0000
Message-ID: <136143.c916872698@nixpkgs.nixlore.dev>
In-Reply-To: <136143@nixpkgs.nixlore.dev>
References: <136143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136143#issuecomment-916872698
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after you talked about it, I checked on it some more, and definitely yes, it's in a lot of places.
If I understand correctly, the fix here is to add a default to the option and to change the enable to use mkEnableOption
