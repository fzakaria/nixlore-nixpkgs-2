From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdns resolution only works on the second try
Date: Wed, 17 Nov 2021 17:18:06 +0000
Message-ID: <146406.c971789796@nixpkgs.nixlore.dev>
In-Reply-To: <146406@nixpkgs.nixlore.dev>
References: <146406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146406#issuecomment-971789796
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restarting `nscd` seems to flush that cache involved. So, resolve (fail), resolve (success), restart nscd, resolve (fail).
