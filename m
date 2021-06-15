From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: 2021.6.4 -> 2021.6.5
Date: Tue, 15 Jun 2021 22:27:56 +0000
Message-ID: <126984.c861876669@nixpkgs.nixlore.dev>
In-Reply-To: <126984@nixpkgs.nixlore.dev>
References: <126984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126984#issuecomment-861876669
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you also change hass-frontend to home-assistant-frontend on line 222?

Removed, as the frontend package can now be found by parse-requirements.py, since it looks at the correct python environment.
