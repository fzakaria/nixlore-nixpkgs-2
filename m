From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kicad: 5.1.9 -> 5.1.10; plus bunch of cleanup
Date: Tue, 27 Apr 2021 17:28:26 +0000
Message-ID: <119986.c827781335@nixpkgs.nixlore.dev>
In-Reply-To: <119986@nixpkgs.nixlore.dev>
References: <119986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119986#issuecomment-827781335
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kicad 5.1.10 released, included that here
also bumped kicad-unstable to latest again
added assert to ensure withWayland is only attempted on kicad-unstable, as only that has the build option
