From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reorganize NixOS profile modules ("archetypes"?)
Date: Mon, 05 Sep 2022 16:07:20 +0000
Message-ID: <189840.c1237258196@nixpkgs.nixlore.dev>
In-Reply-To: <189840@nixpkgs.nixlore.dev>
References: <189840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189840#issuecomment-1237258196
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Template_ is also taken, but _preset_ is a good candidate. It focuses more on the role of the module than how they're implemented, which is good. It's less differentiated from _default_ which already has a specific meaning in modules but that could be a good thing as well, as they are closely related concepts.
