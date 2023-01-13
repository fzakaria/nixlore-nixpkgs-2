From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] netdata: 1.36.1 -> 1.37.1
Date: Fri, 13 Jan 2023 15:19:42 +0000
Message-ID: <207270.c1382008107@nixpkgs.nixlore.dev>
In-Reply-To: <207270@nixpkgs.nixlore.dev>
References: <207270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207270#issuecomment-1382008107
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say to error out if the removed option was in use and the user knows it has been removed. Or add a `netdata-136` for whoever wants to keep using it.
