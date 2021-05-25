From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add backporting action
Date: Tue, 25 May 2021 07:37:43 +0000
Message-ID: <124273.c847628273@nixpkgs.nixlore.dev>
In-Reply-To: <124273@nixpkgs.nixlore.dev>
References: <124273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124273#issuecomment-847628273
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note we also have the `9.needs: port to stable` label already. Of course, there is the ambiguity here when we have two stable branches.

The action [doesn't yet support customizable label naming](https://github.com/zeebe-io/backport-action/issues/36) so for now we'll have to live with some duplication in labels.
