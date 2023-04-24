From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: enable windows cross-compilation, make win-dll-hook link to distant dependancies
Date: Mon, 24 Apr 2023 08:05:21 +0000
Message-ID: <227818.c1519585338@nixpkgs.nixlore.dev>
In-Reply-To: <227818@nixpkgs.nixlore.dev>
References: <227818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227818#issuecomment-1519585338
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that I messed the part that try to not copy dll already loaded by python into the dynload folder. I’ll fix that later today.
