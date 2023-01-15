From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.gassist-text: init at 0.0.7
Date: Sun, 15 Jan 2023 02:50:23 +0000
Message-ID: <209097.c1383036612@nixpkgs.nixlore.dev>
In-Reply-To: <209097@nixpkgs.nixlore.dev>
References: <209097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209097#issuecomment-1383036612
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails like so:

```
        if not await _get_platform(self.hass, domain):
>           raise ValueError(f"No application_credentials platform for {domain}")
E           ValueError: No application_credentials platform for google_assistant_sdk
