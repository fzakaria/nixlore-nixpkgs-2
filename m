From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Seahub fails to start
Date: Tue, 21 Jun 2022 04:09:34 +0000
Message-ID: <173825.c1161239147@nixpkgs.nixlore.dev>
In-Reply-To: <173825@nixpkgs.nixlore.dev>
References: <173825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173825#issuecomment-1161239147
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose this line:
https://github.com/haiwen/seahub/blob/c51346155b2f31e038c3a2a12e69dcc6665502e2/seahub/drafts/apps.py#L8
needs a ``seahub.`` prefix like elsewhere, e.g.
https://github.com/haiwen/seahub/blob/c51346155b2f31e038c3a2a12e69dcc6665502e2/seahub/two_factor/apps.py#L7
