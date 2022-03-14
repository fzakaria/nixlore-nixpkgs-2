From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Mon, 14 Mar 2022 23:00:11 +0000
Message-ID: <164163.c1067382976@nixpkgs.nixlore.dev>
In-Reply-To: <164163@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#issuecomment-1067382976
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could also move the wrapping entirely to the wrapper or use a totally unwrapped program for plugin support and add the required variables only later. There are multiple ways to fix this independently of binary wrapper.

Sounds like working around a technical limitation that has no raison d'être ("can't have more than one layer of wrappers")
