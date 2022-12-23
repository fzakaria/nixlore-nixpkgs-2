From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-agent: 0.29.0 -> 0.30.1
Date: Fri, 23 Dec 2022 12:11:19 +0000
Message-ID: <207090.c1363902072@nixpkgs.nixlore.dev>
In-Reply-To: <207090@nixpkgs.nixlore.dev>
References: <207090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207090#issuecomment-1363902072
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like journald support was accidentially removed, [v0.30.1](https://github.com/grafana/agent/releases/tag/v0.30.1) got released an hour ago.

Can you update the PR to include this, and make sure it still works for us? I recall there was some `libsystemd` dlopen-ing happening…
