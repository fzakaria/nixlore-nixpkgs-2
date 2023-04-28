From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-sass-embedded: init at 1.62.1
Date: Fri, 28 Apr 2023 23:12:58 +0000
Message-ID: <227286.c1528183492@nixpkgs.nixlore.dev>
In-Reply-To: <227286@nixpkgs.nixlore.dev>
References: <227286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227286#issuecomment-1528183492
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure that digging around more, we could narrow down the cause of the segfault when building from source, but since #228716 depends on this, and fixes multiple CVE's I'm going to merge this.
