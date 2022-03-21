From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect tests fail for non-sandboxed, non-NixOS builds due to system()
Date: Mon, 21 Mar 2022 20:41:39 +0000
Message-ID: <164754.c1074398327@nixpkgs.nixlore.dev>
In-Reply-To: <164754@nixpkgs.nixlore.dev>
References: <164754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164754#issuecomment-1074398327
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like (if which sh does not start with $store_root) might work. Note that the prefix is not / should not be hardcoded.
