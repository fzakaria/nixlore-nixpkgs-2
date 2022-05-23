From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: allow overriding yarnSha256
Date: Mon, 23 May 2022 23:37:19 +0000
Message-ID: <174202.c1135241826@nixpkgs.nixlore.dev>
In-Reply-To: <174202@nixpkgs.nixlore.dev>
References: <174202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174202#issuecomment-1135241826
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

really `yarnSha256` might want to be moved into a separate file in `dependenciesDir` so it can be updated with the update script, but i'm not really sure how to add that to the update script.
