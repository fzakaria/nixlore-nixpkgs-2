From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] transmission: patch to load legacy openssl provider
Date: Sat, 18 Feb 2023 15:24:03 +0000
Message-ID: <216953.c1435699421@nixpkgs.nixlore.dev>
In-Reply-To: <216953@nixpkgs.nixlore.dev>
References: <216953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216953#issuecomment-1435699421
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like a good reason to maybe revert https://github.com/NixOS/nixpkgs/pull/209341 then until we switch to transmission 4.0? WDYT?

EDIT: assuming we confirm Qt bringing another openssl version is indeed the root cause.
