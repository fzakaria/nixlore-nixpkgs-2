From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] fix passing qt5 version to pythonInterpreters
Date: Sun, 27 Sep 2020 17:49:49 +0000
Message-ID: <98854.c699665979@nixpkgs.nixlore.dev>
In-Reply-To: <98854@nixpkgs.nixlore.dev>
References: <98854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98854#issuecomment-699665979
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qutebrowser has [issues](https://github.com/qutebrowser/qutebrowser/search?q=5.15&type=issues) with 5.15 and to have a 5.15 qutebrowser you can simply use libsForQt5.callPackage without the python part of that patch. I do not understand fully what's happening.
