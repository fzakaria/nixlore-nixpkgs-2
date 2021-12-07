From: "michzappa" <michzappa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ibus-cangjie init at 2.4
Date: Tue, 07 Dec 2021 03:18:47 +0000
Message-ID: <149217.c987530916@nixpkgs.nixlore.dev>
In-Reply-To: <149217@nixpkgs.nixlore.dev>
References: <149217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149217#issuecomment-987530916
X-GitHub-Login: michzappa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding to NixOS system config as one does other ibus engines results in a selectable, but not fully functional, experience. I am still trying to figure out what gtk dependencies are required since the preferences menu does not open and to me that is the likely culprit given how other ibus engines are packaged.

The input method does not seem to be active most of the time when it is selected, but I once had it kick into action for no reason.
