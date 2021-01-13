From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut-bin: init at 3.33.1
Date: Wed, 13 Jan 2021 19:46:51 +0000
Message-ID: <108512.c759698793@nixpkgs.nixlore.dev>
In-Reply-To: <108512@nixpkgs.nixlore.dev>
References: <108512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108512#issuecomment-759698793
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just performed some modifications:
  * Use `lib` instead of `stdenv.lib` to fit #108938.
  * Bug fix on the source URL for Mac dmg pack. I had forgotten to change the owner name when copy-paste the expression from another work of mine.
