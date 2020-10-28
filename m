From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Hass nabucasa.0.37.1
Date: Wed, 28 Oct 2020 21:56:51 +0000
Message-ID: <101958.c718231986@nixpkgs.nixlore.dev>
In-Reply-To: <101958@nixpkgs.nixlore.dev>
References: <101958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101958#issuecomment-718231986
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The hass-nabucasa test suite runs on python38.
- The `test_key_too_short` issue has been closed and the result was the ecdsa<0.15 pin https://github.com/mpdavis/python-jose/issues/176#issuecomment-666005314, so we might want to override ecdsa.
