From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfinmediaplayer segfaults
Date: Thu, 08 Dec 2022 20:45:51 +0000
Message-ID: <205141.c1343332068@nixpkgs.nixlore.dev>
In-Reply-To: <205141@nixpkgs.nixlore.dev>
References: <205141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205141#issuecomment-1343332068
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could it be a poor handling of version mismatch between server and client?

No, I don't think so, I managed to reproduce the segfault using jellyfin server also from NixOS 22.11. (Initially I was using server on 22.05 and client on 22.11.)
