From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/unifi-video: add deprecation warning for openFirewall
Date: Wed, 23 Mar 2022 08:28:12 +0000
Message-ID: <164377.r918374235@nixpkgs.nixlore.dev>
In-Reply-To: <164377@nixpkgs.nixlore.dev>
References: <164377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164377#pullrequestreview-918374235
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

it doesn't quite follow the example: renaming the option should be done with mkRenamedOption to get a warning about the renaming instead of a build error, and a changelog entry for this change in behaviour is also warranted.
