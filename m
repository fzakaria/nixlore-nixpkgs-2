From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adb-enhanced: init at 2.5.9
Date: Sat, 20 Feb 2021 23:14:03 +0000
Message-ID: <113839.r594791806@nixpkgs.nixlore.dev>
In-Reply-To: <113839@nixpkgs.nixlore.dev>
References: <113839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113839#pullrequestreview-594791806
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It seems that Java is a runtime requirement as at least one [subprocess is calling it](https://github.com/ashishb/adb-enhanced/blob/master/adbe/adb_enhanced.py#L1506).
