From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua/updater: fix a few issues
Date: Sat, 22 Apr 2023 13:17:36 +0000
Message-ID: <227513.c1518655589@nixpkgs.nixlore.dev>
In-Reply-To: <227513@nixpkgs.nixlore.dev>
References: <227513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227513#issuecomment-1518655589
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running the updater fails because lua-iconv's rockspec indicates a wrong url but that's an orthogonal problem that has always existed. I have done preliminary work to work around that but let's merge this for now.
