From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pantheon.wingpanel-indicator-sound: 6.0.1 -> 6.0.2
Date: Tue, 25 Oct 2022 01:39:50 +0000
Message-ID: <197601.c1289863680@nixpkgs.nixlore.dev>
In-Reply-To: <197601@nixpkgs.nixlore.dev>
References: <197601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197601#issuecomment-1289863680
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we want to do https://github.com/elementary/wingpanel-indicator-sound/pull/244 so GSD can be picked up by `wingpanel-with-indicators` correctly (though we already pull it in from `switchboard-with-plugs.buildInputs` via `wingpanel-applications-menu`, but it still make sense for me to do it)? :thinking:
