From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octoprint: freeze deps and fix build
Date: Wed, 24 Jun 2020 20:21:54 +0000
Message-ID: <91417.c649050044@nixpkgs.nixlore.dev>
In-Reply-To: <91417@nixpkgs.nixlore.dev>
References: <91417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91417#issuecomment-649050044
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I don't think disabling `uvloop` on 3.8 is a workable solution.  Lots of stuff depends on it and 3.8 is now the default.  We should either fix it or disable the tests completely.
