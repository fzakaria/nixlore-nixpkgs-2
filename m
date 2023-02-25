From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud-notify_push: 0.5.0 -> 0.6.0
Date: Sat, 25 Feb 2023 23:51:56 +0000
Message-ID: <218022.c1445229225@nixpkgs.nixlore.dev>
In-Reply-To: <218022@nixpkgs.nixlore.dev>
References: <218022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218022#issuecomment-1445229225
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like I didn't add the actual test to `passthru` in #201780. Maybe we should do that. Either here or in a separate PR. Because if that were there, then ofborg would tell us if it succeeded and I wouldn't need to build that manually locally.
