From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Fri, 29 Apr 2022 21:06:07 +0000
Message-ID: <169296.c1113731520@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1113731520
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> . Who would use qmake in a shiny project targeting qt6 anyway.

The people developing PyQt, apparently. This library (and  PyQt-builder) is used by ~100 packages, including qutebrowser, matplotlib and poppler. This alone should justify qmake support.
