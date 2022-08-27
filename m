From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: additional config options
Date: Sat, 27 Aug 2022 16:32:46 +0000
Message-ID: <188273.c1229223432@nixpkgs.nixlore.dev>
In-Reply-To: <188273@nixpkgs.nixlore.dev>
References: <188273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188273#issuecomment-1229223432
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault Can I disable dynamic user by default (with version gate, of course)?

That would be nicer for interop — as we can re-use klipper user for moonraker by default.

(cause moonraker upstream is [changing ownership on files it touches](https://github.com/Arksine/moonraker/issues/311), and that messes with klipper if it's using a different group)
