From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adb-enhanced: init at 2.5.9
Date: Sun, 21 Feb 2021 02:18:33 +0000
Message-ID: <113839.c782782901@nixpkgs.nixlore.dev>
In-Reply-To: <113839@nixpkgs.nixlore.dev>
References: <113839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113839#issuecomment-782782901
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that Java is a runtime requirement as at least one [subprocess is calling it](https://github.com/ashishb/adb-enhanced/blob/master/adbe/adb_enhanced.py#L1506).

Thanks for pointing this out!
I added `jdk` to `propagatedBuildInputs`. Is this ok?
