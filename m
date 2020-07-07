From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] chore: modernize PR template
Date: Tue, 07 Jul 2020 23:30:52 +0000
Message-ID: <92612.r444306675@nixpkgs.nixlore.dev>
In-Reply-To: <92612@nixpkgs.nixlore.dev>
References: <92612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92612#pullrequestreview-444306675
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice. I like the simplification and having a single tool do as much as work possible will make reviewing much easier.

Only serious issue is making the local eval mandatory. Sure, `nixpkgs-preview` can take eval results from ofborg but that is not available before PR is opened and even a while after. Not sure if the local eval is even necessary, maybe we could just disable it, ofborg will eval it either way.
