From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: fix VM state directory deletion
Date: Fri, 11 Sep 2020 08:56:22 +0000
Message-ID: <97346.c690966810@nixpkgs.nixlore.dev>
In-Reply-To: <97346@nixpkgs.nixlore.dev>
References: <97346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97346#issuecomment-690966810
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Errrr, I did not know this script could be evaluated from outside of `__main__`, my bad.

See https://github.com/NixOS/nixpkgs/pull/97746 for a one liner fix.
