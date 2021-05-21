From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: use libwebsockets 4.x
Date: Fri, 21 May 2021 19:51:07 +0000
Message-ID: <123917.c846216437@nixpkgs.nixlore.dev>
In-Reply-To: <123917@nixpkgs.nixlore.dev>
References: <123917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123917#issuecomment-846216437
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires libwebsockets to be compiled with -DLWS_WITH_EXTERNAL_POLL=ON. In that case at least mosquitto starts with the specified config.
