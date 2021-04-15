From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Thu, 15 Apr 2021 04:53:34 +0000
Message-ID: <113244.c820093812@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#issuecomment-820093812
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a bit of a hiccup while weasyprint was not building. Pulled in a lot of suggestions. Barring any objections, I'm looking to merge this to have a more stable base for further improvements and fixes.

Things that should go into new issues:
- [ ] more testing of mail subsystems and between services
- [ ] move docs to markdown
- [ ] more integration tests
- [ ] remove use of tmpfile rules
- [ ] refactor how python package is overriden
