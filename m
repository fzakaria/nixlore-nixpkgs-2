From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.0.3 -> 21.1.1
Date: Fri, 23 Apr 2021 15:59:35 +0000
Message-ID: <119558.c825756303@nixpkgs.nixlore.dev>
In-Reply-To: <119558@nixpkgs.nixlore.dev>
References: <119558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119558#issuecomment-825756303
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I wish... :) Unfortunately the `@@` is likely only some coincidence. I forgot to include a hexdump but when I viewed that file with Vim inside a virtual terminal I got some additional "garbage" (very strange/exotic characters). So I've got the feeling that something's terribly going wrong (memory corruption?) and some "random garbage" will end up being used (also forgot / didn't have enough time to check if it's a constant value or if it changes every time - but something's definitely very broken).
