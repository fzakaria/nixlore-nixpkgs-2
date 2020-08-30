From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] so: init at 0.4.2
Date: Sun, 30 Aug 2020 06:20:14 +0000
Message-ID: <96540.c683381800@nixpkgs.nixlore.dev>
In-Reply-To: <96540@nixpkgs.nixlore.dev>
References: <96540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96540#issuecomment-683381800
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should be fixed

Thanks a lot for the fixes! I missed one thing in my review yesterday, we usually take specific frameworks as an argument (e.g. `Security`) rather than `darwin`. This e.g. makes it easier for downstream users to override such frameworks. I have amended the commit to fix this. Once ofborg is happy, this PR should be good to go.
