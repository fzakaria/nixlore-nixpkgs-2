From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 28 Feb 2022 06:49:08 +0000
Message-ID: <162063.c1053942610@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1053942610
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I updated `services.logrotate.extraConfig` to add lines at top of the file instead of at bottom of the file in an earlier PR for this reason ( #159187 ), so you might want to try again. With this PR the new way of doing it is with the `services.logrotate.settings` attrset, which will also appear at the ~bottom~ top! top I meant top.

Then need to remove this option from the list of deprecated.
