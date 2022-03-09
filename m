From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Wed, 09 Mar 2022 11:20:40 +0000
Message-ID: <162063.c1062818388@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1062818388
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated just frequencies as discussed above. Note this doesn't change any existing (obsolete) paths default, as the paths suboption attrs defaults will prevail, so it's pretty safe to do now.
Leaving the change from notifempty to create for later unless others think we should update our defaults to be closer from other distros.
