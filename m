From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: Install default KDE apps for music, images and documents
Date: Thu, 17 Jun 2021 05:21:51 +0000
Message-ID: <101725.c862934831@nixpkgs.nixlore.dev>
In-Reply-To: <101725@nixpkgs.nixlore.dev>
References: <101725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101725#issuecomment-862934831
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel, I disagree on the minimal flag. That will just lead to someone saying "oh, now khelpcenter needs to be behind that same flag because I don't need help and same with spectacle because I don't do screenshots". I'm *much* in favour of merging this as-is as it makes for a better out of the box experience and the negative impact is just a little extra space used which in the grand scheme of things is just noise.

That being said, having a granular mechanism would be great, but as nobody has done that yet, let's just get this in. Do you feel very strongly about the `minimal` flag?
