From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lima: init at 0.5
Date: Sun, 17 Jan 2021 10:24:54 +0000
Message-ID: <109506.c761767115@nixpkgs.nixlore.dev>
In-Reply-To: <109506@nixpkgs.nixlore.dev>
References: <109506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109506#issuecomment-761767115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I create separate PRs for each of them including powerdns-admin itself, or can I batch them into one PR?

If they are all required for powerdns-admin and are pretty simple than you can put them into the PR of powerdns-admin. If there are more complicated ones then the merge could be a bit delayed because we need to review all of them. We can always split something out if the PR grows to big.
