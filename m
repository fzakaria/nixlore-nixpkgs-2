From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: 2.3.2 -> 3.4.1
Date: Fri, 10 Feb 2023 18:07:04 +0000
Message-ID: <204005.c1426160888@nixpkgs.nixlore.dev>
In-Reply-To: <204005@nixpkgs.nixlore.dev>
References: <204005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204005#issuecomment-1426160888
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we know if the there's a specific port that the app uses? Ideally we'd be able to just open that port.

Imo this feels like a bug either in the app or NixOS: the user shouldn't be required to disable or open their firewall to have full functionality of Unity Hub. Maybe we should file a report upstream?
