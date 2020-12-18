From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Merge ungoogled-chromium back into the chromium expressions
Date: Fri, 18 Dec 2020 15:28:52 +0000
Message-ID: <106475.c748156920@nixpkgs.nixlore.dev>
In-Reply-To: <106475@nixpkgs.nixlore.dev>
References: <106475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106475#issuecomment-748156920
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 thanks for notifying me! be94a4cf235ca11e05a549a1128bc2ae19ab4293 should hopefully fix it (not completely sure if there was a second problem - I was actually aware of this one but didn't expect that Hydra would try to evaluate `ungoogled-chromium.chromeSrc` - my bad, sorry about that - but it seems like it will eagerly evaluate all attributes, even if they're not required/used anywhere).
