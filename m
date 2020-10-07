From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix picard crash: use consistent qt5 version
Date: Wed, 07 Oct 2020 13:53:58 +0000
Message-ID: <99465.c704951963@nixpkgs.nixlore.dev>
In-Reply-To: <99465@nixpkgs.nixlore.dev>
References: <99465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99465#issuecomment-704951963
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why 5.14 was chosen at the time. Investigating now, It seems it was done because of feedback here https://github.com/NixOS/nixpkgs/pull/97586#discussion_r487842915.

This makes no sense. Python doesn't use 5.14 because qtbrowser uses 5.15. Also, #97586 was after the change to use 5.15 (see https://github.com/NixOS/nixpkgs/issues/99458#issuecomment-703910777).
