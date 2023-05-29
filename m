From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thelounge: fix build
Date: Mon, 29 May 2023 14:05:02 +0000
Message-ID: <233511.c1567182450@nixpkgs.nixlore.dev>
In-Reply-To: <233511@nixpkgs.nixlore.dev>
References: <233511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233511#issuecomment-1567182450
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Production is running with it, without any hiccups. :)

It seems that it is not really without hiccups, when upgrading, the service launches, but the message history cannot be read, as it throws : 
`thelounge[158468]: 2023-05-29 13:41:45 [ERROR] Unable to load sqlite3 module. See https://github.com/mapbox/node-sqlite3/wiki/Binaries`
