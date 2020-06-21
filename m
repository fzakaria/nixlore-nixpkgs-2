From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unbreak dsniff by partially reverting a commit to libpcap
Date: Sun, 21 Jun 2020 13:10:12 +0000
Message-ID: <91221.c647126297@nixpkgs.nixlore.dev>
In-Reply-To: <91221@nixpkgs.nixlore.dev>
References: <91221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91221#issuecomment-647126297
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your review, @FRidh! Indeed, the static library seems to be built anyway. I believe that multiple outputs are above my current paygrade.

I'm now using `dontDisableStatic`, and have dsniff override this attribute to `true`, in a similar fashion as with several other libraries dsniff depends on. Is that better?
