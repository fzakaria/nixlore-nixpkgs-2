From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Collabora Online Development Edition & Nextcloud support
Date: Fri, 15 Nov 2024 21:00:20 +0000
Message-ID: <218878.c2479915298@nixpkgs.nixlore.dev>
In-Reply-To: <218878@nixpkgs.nixlore.dev>
References: <218878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218878#issuecomment-2479915298
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@456634 I've been able to configure nginx with a singular `/` location with `proxyPass`, and both websockets locations with `proxyPass` and `proxyWebsockets`. Are the other locations _really_ mandatory then? I avoided needing to set `priority` that way.

---

I can confirm that I also see the errors about the branding files or when trying to export to PDF.

Additionally, I also see some `Socket write returned -1 (EPIPE: Broken pipe)| net/Socket.hpp:1484` errors which I haven't been able to correlate with my actions in Nextcloud.
