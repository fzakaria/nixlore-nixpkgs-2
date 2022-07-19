From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: support HA cluster
Date: Tue, 19 Jul 2022 13:01:34 +0000
Message-ID: <182085.c1189024871@nixpkgs.nixlore.dev>
In-Reply-To: <182085@nixpkgs.nixlore.dev>
References: <182085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182085#issuecomment-1189024871
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how are we supposed to build a HA cluster? (With 3 or more servers)

I (and likely others) haven't tested HA with K3s. (Mostly because I don't need the feature myself.) As you just pointed out, a solution seem straight forward, feel free to propose a PR fixing the shortcomings you found. Also make sure to add a test to validate the HA feature. Or we might not notice when it breaks (as we aren't using it).
