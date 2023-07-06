From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: archive on Darwin embed date
Date: Thu, 06 Jul 2023 13:00:51 +0000
Message-ID: <240014.c1623640439@nixpkgs.nixlore.dev>
In-Reply-To: <240014@nixpkgs.nixlore.dev>
References: <240014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240014#issuecomment-1623640439
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that Darwin does not use `llvm-ranlib` because it’s not a drop-in replacement. It should work, but some build processes (like Qt’s) would have to be patched not to assume Apple’s `ranlib`.
