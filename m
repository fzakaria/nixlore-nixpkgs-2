From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_wireplumber:_0.4.6_=E2=86=92_0.4.7?=
Date: Fri, 14 Jan 2022 16:09:23 +0000
Message-ID: <154881.c1013257246@nixpkgs.nixlore.dev>
In-Reply-To: <154881@nixpkgs.nixlore.dev>
References: <154881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154881#issuecomment-1013257246
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works, in fact it has even nicer behaviour than the previous one by restoring the default device that was configured before switching the default to a bluetooth headset when said headset disconnects. The previous patch would pick the wrong device in that situation.
