From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misc: replace name with pname&version
Date: Tue, 17 Aug 2021 08:06:21 +0000
Message-ID: <133674.c900084988@nixpkgs.nixlore.dev>
In-Reply-To: <133674@nixpkgs.nixlore.dev>
References: <133674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133674#issuecomment-900084988
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think a variable should be used, when the content changes often or is unpredictable. in our cases the package name does not really change, but the version does. Additionally by having a single variable; it might be easier to debug the URL if something is broken.
