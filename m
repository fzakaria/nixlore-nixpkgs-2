From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] home-assistant: 2023.1.4 -> 2023.1.5
Date: Wed, 18 Jan 2023 17:10:35 +0000
Message-ID: <211210.c1387429088@nixpkgs.nixlore.dev>
In-Reply-To: <211210@nixpkgs.nixlore.dev>
References: <211210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211210#issuecomment-1387429088
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to fix fastparquet to get environment_canada to work (via dask and imagio). Needed to update dask to be compatible with fastparquet, so here we are.

Still the tests for recorder, repairs and caldav are my primary worries and I'm not yet sure where their failures originate.
