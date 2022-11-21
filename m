From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puddletag: fix permissions so our wrapper works
Date: Mon, 21 Nov 2022 08:08:14 +0000
Message-ID: <201599.c1321636883@nixpkgs.nixlore.dev>
In-Reply-To: <201599@nixpkgs.nixlore.dev>
References: <201599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201599#issuecomment-1321636883
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. I think we were not at the same page. I only looked at the diff and assumed the qtWrapper was removed. But that is not the case, it runs automatically if in `nativeBuildInputs` which I had forgotten.

Thanks for fixing puddletag!
