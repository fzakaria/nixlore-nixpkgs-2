From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OctoPrint build breaks on unstable because of a missing watchdog==0.10.4 dependency
Date: Thu, 04 Feb 2021 13:21:45 +0000
Message-ID: <111810.c773299123@nixpkgs.nixlore.dev>
In-Reply-To: <111810@nixpkgs.nixlore.dev>
References: <111810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111810#issuecomment-773299123
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated watchdog to 1.0.2 [recently](https://github.com/NixOS/nixpkgs/pull/111619). In https://github.com/NixOS/nixpkgs/pull/111661/commits/7938f40c354de69a08e3ddfdd75f984abf872739 `octoprint` was made aware of this change yesterday.
