From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.4.2 -> 1.0
Date: Thu, 13 Oct 2022 19:28:27 +0000
Message-ID: <195416.c1278087082@nixpkgs.nixlore.dev>
In-Reply-To: <195416@nixpkgs.nixlore.dev>
References: <195416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195416#issuecomment-1278087082
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'll amend this appropriately.

However, I'm currently still figuring out the handling of some weird
behaviour when a menuprogram other than menuChoice.
Maybe the deps of the script shouldn't be appended to $PATH, but instead
$PATH should be set to the deps? Also, your patch is missing the `bc` dep
for `mepo_ui_helper_pref_pan.sh`.
