From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electrum: broken on master because of dnspython update
Date: Thu, 27 Aug 2020 16:52:19 +0000
Message-ID: <96477.c682068247@nixpkgs.nixlore.dev>
In-Reply-To: <96477@nixpkgs.nixlore.dev>
References: <96477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96477#issuecomment-682068247
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there are more failures due to this update, we may want to do this. Otherwise, electrum should instead override the Python package set with a version that fulfills its requirements.
