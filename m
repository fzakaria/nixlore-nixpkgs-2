From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Github runner v2.296.2 failing
Date: Thu, 29 Sep 2022 11:44:51 +0000
Message-ID: <193507.c1262161340@nixpkgs.nixlore.dev>
In-Reply-To: <193507@nixpkgs.nixlore.dev>
References: <193507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193507#issuecomment-1262161340
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue happens when you `config.sh remove` the runner. Simple workaround: Add a new runner on the Github settings page of your repo as the former incantation will remove the one that you configured already.
