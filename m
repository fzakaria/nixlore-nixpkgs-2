From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redpanda: unbreak client and mark server as broken
Date: Fri, 13 Oct 2023 15:15:30 +0000
Message-ID: <260872.c1761687288@nixpkgs.nixlore.dev>
In-Reply-To: <260872@nixpkgs.nixlore.dev>
References: <260872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260872#issuecomment-1761687288
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And commit title uses no-longer-existing `redpanda` instead of the renamed `redpanda-client` so OfBorg doesn't know what to build. Could you split the changes into separate commits and refer to the client via its new attribute name?

@ofborg build redpanda-client
