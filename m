From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libsForQt5.plasmaMobileGear: 21.08 -> 22.04
Date: Fri, 13 May 2022 19:07:23 +0000
Message-ID: <153329.c1126362422@nixpkgs.nixlore.dev>
In-Reply-To: <153329@nixpkgs.nixlore.dev>
References: <153329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153329#issuecomment-1126362422
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the diff LGTM, not sure if can properly test otherwise since I'm having trouble with getting any useful output when trying to enable a display manager. It's probably due to an unrelated bug somewhere :(.

Just to have it noted somewhere, for some reason the users belonging to the modules (sddm, lightdm) are not created at all...

Thanks a lot for taking care of these packages!
