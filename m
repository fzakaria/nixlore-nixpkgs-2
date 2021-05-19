From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] chia: init at 1.1.5
Date: Wed, 19 May 2021 07:27:09 +0000
Message-ID: <122324.r662850513@nixpkgs.nixlore.dev>
In-Reply-To: <122324@nixpkgs.nixlore.dev>
References: <122324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122324#pullrequestreview-662850513
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks pretty clean and well done.

Tested and it's working; the GUI isn't included but that beast can come at another time.

For completeness sake; maybe also set `meta.platform = platforms.all;` as chia should be able to run on all of them.

I'm not so sure about the cmake patches; is there not a built-in mechanism of overriding dependencies that are supposed to be fetched? They don't seem too unmaintainable though.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
