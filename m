From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [gnome] Pantheon: drop dark style preference patch part 1
Date: Sat, 12 Mar 2022 13:24:10 +0000
Message-ID: <163828.c1065883058@nixpkgs.nixlore.dev>
In-Reply-To: <163828@nixpkgs.nixlore.dev>
References: <163828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163828#issuecomment-1065883058
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah no... I only read the change log, but when I actually test this, look like this does not work :-(

Looking into it, in the worst case we have to keep (and rebase) the patch. I though when dark style preference work for libadwaita apps in Pantheon it should also work for libhandy apps when the app opt in :crying_cat_face:
