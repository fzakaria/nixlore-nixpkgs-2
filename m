From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invidious: startup fails with local database due to auth failures
Date: Sun, 30 Jan 2022 09:08:01 +0000
Message-ID: <157361.c1025100886@nixpkgs.nixlore.dev>
In-Reply-To: <157361@nixpkgs.nixlore.dev>
References: <157361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157361#issuecomment-1025100886
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR that switches from using a dynamic user to a system user which worked for me. If you can, please test if that fix also works for you.
