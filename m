From: "ekimber" <ekimber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq-desktop: Add UI scale option
Date: Mon, 12 Dec 2022 16:10:18 +0000
Message-ID: <205153.c1346805141@nixpkgs.nixlore.dev>
In-Reply-To: <205153@nixpkgs.nixlore.dev>
References: <205153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205153#issuecomment-1346805141
X-GitHub-Login: ekimber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emmanuelrosa

I've modified it along the lines you suggested, except that it is just a list of string options, e.g.
`bisq-desktop.override {
    javaToolOptsFunc = defaults: defaults ++ [ "-Dglass.gtk.uiScale=2.0" ]; };`
