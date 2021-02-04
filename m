From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OctoPrint build breaks on unstable because of a missing watchdog==0.10.4 dependency
Date: Thu, 04 Feb 2021 15:19:28 +0000
Message-ID: <111810.c773387001@nixpkgs.nixlore.dev>
In-Reply-To: <111810@nixpkgs.nixlore.dev>
References: <111810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111810#issuecomment-773387001
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root cause of the problem is that `octoprint is pinning the watchdog release. Let's see if they are willing to lift the version constraint: https://github.com/OctoPrint/OctoPrint/issues/4002
