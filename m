From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: abseil-cpp LTS is out of date
Date: Sat, 16 Jul 2022 03:01:07 +0000
Message-ID: <181672.c1186074851@nixpkgs.nixlore.dev>
In-Reply-To: <181672@nixpkgs.nixlore.dev>
References: <181672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181672#issuecomment-1186074851
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Abseil’s “live at HEAD” approach has meant that Abseil upgrades have generally broken many builds in the past, which is why there are multiple versions. You’re welcome to add a third version (this itself shouldn’t need to target `staging`), and to move packages over to using it *if* you verify that they still build (this may or may not need to target `staging` depending on the blast radius).
