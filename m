From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] services.postgresql: Allow configuration of user roles in ensureUser
Date: Fri, 25 Nov 2022 02:21:58 +0000
Message-ID: <200724.c1326955971@nixpkgs.nixlore.dev>
In-Reply-To: <200724@nixpkgs.nixlore.dev>
References: <200724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200724#issuecomment-1326955971
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it a bit more, maybe it would be better to move all these ensure options into a separate module (accessible under e.g. `services.postgresql.provision` to follow what Grafana does). That way it would be clearer that this is something extra.
