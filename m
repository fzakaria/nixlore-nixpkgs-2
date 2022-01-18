From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.3.3 -> 21.3.4
Date: Tue, 18 Jan 2022 21:00:27 +0000
Message-ID: <154926.c1015829337@nixpkgs.nixlore.dev>
In-Reply-To: <154926@nixpkgs.nixlore.dev>
References: <154926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154926#issuecomment-1015829337
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @primeos: this sounds OK to merge to me. Still waiting for something? (I see the "draft" status)

Yes, I was hoping for https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/14505 to be merged soon (https://github.com/NixOS/nixpkgs/pull/154926#pullrequestreview-852184906) to ensure that the referenced commit (patch URL) will not be GCed (in case the MR gets updated) but it should already be good to go (AFAIK Hydra will cache that patch anyway so it should only be an "issue" (minor annoyance) for people who don't use the official binary cache). So feel free to merge ;)
