From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: 3.23 -> 3.23.1
Date: Mon, 04 Oct 2021 15:41:20 +0000
Message-ID: <139794.c933610770@nixpkgs.nixlore.dev>
In-Reply-To: <139794@nixpkgs.nixlore.dev>
References: <139794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139794#issuecomment-933610770
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From looking at the gpsd changelog (https://gitlab.com/gpsd/gpsd/-/blob/master/NEWS), and looking at the output of nixpkgs-review (still running, I will post results here), the issue is that gpsd renamed a few macros. Once i have the full nixpkgs-review output it shouldnt be difficult to regex replace the macros in the failing packages patch phase. We're going to need to do that anyways for any dependent packages that arent maintained upstream.

That said, i'm not opposed to a rollback for a while to give maintained projects some time to fix it on their end.
