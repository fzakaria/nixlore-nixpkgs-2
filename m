From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: 3.8.6 -> 3.9.2
Date: Sat, 17 Jun 2023 12:01:03 +0000
Message-ID: <229144.c1595723590@nixpkgs.nixlore.dev>
In-Reply-To: <229144@nixpkgs.nixlore.dev>
References: <229144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229144#issuecomment-1595723590
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole Maven ecosystem in nixpkgs seem to be unmaintained, I'm not sure who to turn to...

On the Maven update itself, have you checked that the new hashes are deterministic? If so, let's update the hashes in a PR that will replace this automatic one.

Also, JUnit 4.12 is very outdated and should be marked as insecure (CVE-2020-15250), it even seems right to remove it and its reverse dependencies completely from nixpkgs.
