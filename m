From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: place alsaLib in lib search patch
Date: Thu, 22 Oct 2020 11:43:41 +0000
Message-ID: <101314.r514634850@nixpkgs.nixlore.dev>
In-Reply-To: <101314@nixpkgs.nixlore.dev>
References: <101314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101314#pullrequestreview-514634850
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Finally! Someone figured it out.  Thank you!
I tested that:
- Firefox builds
- Audio via ALSA works
- `nixosTests.firefox` passes

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
