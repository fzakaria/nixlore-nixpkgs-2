From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: 29 -> 30
Date: Fri, 13 May 2022 17:51:34 +0000
Message-ID: <172845.c1126298207@nixpkgs.nixlore.dev>
In-Reply-To: <172845@nixpkgs.nixlore.dev>
References: <172845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172845#issuecomment-1126298207
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well all of those dependencies are from https://github.com/c-util. Currently there appear to be no other uses of these in `nixpkgs`, so I think there is very little gain from packaging them separately. But once other projects start to depend on these I will happily do so.
