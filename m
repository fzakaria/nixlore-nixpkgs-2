From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-users-groups: update hashedPassword in /etc/shadow
Date: Sat, 24 Dec 2022 17:55:07 +0000
Message-ID: <207593.c1364564058@nixpkgs.nixlore.dev>
In-Reply-To: <207593@nixpkgs.nixlore.dev>
References: <207593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207593#issuecomment-1364564058
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should, yes, as that just replaces the shadow file each time. Not sure of the specifics of the (intended) mutable users logic off the top is my head (specifically with regards to how state tracking and the existing shadow file interact), but making your users immutable would definitely fix this.
