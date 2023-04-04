From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.3.8 -> 3.7.9
Date: Tue, 04 Apr 2023 06:57:17 +0000
Message-ID: <224090.c1495445653@nixpkgs.nixlore.dev>
In-Reply-To: <224090@nixpkgs.nixlore.dev>
References: <224090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224090#issuecomment-1495445653
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try `flutter build linux`. AndroidSDK and gradle stuff is not included in this derivation by intent, as it would make the size huge (like 4GB)
