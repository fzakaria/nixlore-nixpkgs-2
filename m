From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821au: 2021-11-05 -> 2022-03-08
Date: Sun, 27 Mar 2022 12:34:13 +0000
Message-ID: <165028.c1079922185@nixpkgs.nixlore.dev>
In-Reply-To: <165028@nixpkgs.nixlore.dev>
References: <165028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165028#issuecomment-1079922185
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I think the current value makes more sense.  morrownr/8821au is the homepage of the 8821au driver as a whole, and morrownr/8821au-20210708 is the location of the current implementation.  Using the 8821au repo as the homepage means it'll always link to the current version, which I think is desirable for a homepage and inline with how normal homepages work.  I think using multiple GitHub repositories like this is a very strange way of working, but it is what it is.
