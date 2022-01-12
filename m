From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: 2021.12.8 -> 2021.12.9
Date: Wed, 12 Jan 2022 22:33:44 +0000
Message-ID: <154545.c1011511698@nixpkgs.nixlore.dev>
In-Reply-To: <154545@nixpkgs.nixlore.dev>
References: <154545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154545#issuecomment-1011511698
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken due to a pytest-httpx update that updated multiple dependencies in incompatible ways, so we have to wait for the next home-assistant release to catch up. Marking this PR as a draft. Until then home-assistant remains broken on master.
