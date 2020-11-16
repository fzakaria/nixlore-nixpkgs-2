From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transition from paperspace to gradient
Date: Mon, 16 Nov 2020 04:06:20 +0000
Message-ID: <103841.r530907770@nixpkgs.nixlore.dev>
In-Reply-To: <103841@nixpkgs.nixlore.dev>
References: <103841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103841#pullrequestreview-530907770
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks, but you'll definitely need to retarget this to be based on the `staging` branch instead, because it will effectively rebuild the world. We can't merge this until then, so I'm just putting in a soft `Request Changes` &mdash; other than that your changes look fine to me, but someone like Jon or Frederik should take a look.

Note that GitHub handles moving PRs onto new base branches very poorly (so poorly, in fact, that I cannot even describe how to do it properly; everybody messes it up completely for a reason, I suppose!) and it often ends up pinging hundreds of maintainers in the process, so you might actually want to just close this PR and open a new one...
