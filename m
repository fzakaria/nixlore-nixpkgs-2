From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: 4.3.0 -> 4.3.1
Date: Mon, 11 Apr 2022 21:20:30 +0000
Message-ID: <168304.c1095577474@nixpkgs.nixlore.dev>
In-Reply-To: <168304@nixpkgs.nixlore.dev>
References: <168304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168304#issuecomment-1095577474
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I updated mosquitto to use 4.x and it seems to work fine. I haven't done performance testing but it seems to be working fine (see https://github.com/NixOS/nixpkgs/pull/123917). Also, nobody complained yet which I think also is a good sign.

I'm going to make an issue upstream for ttyd, not sure if they're doing something wrong or if libwebsockets has a bug.
