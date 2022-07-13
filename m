From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meld on Mac M1 is broken.
Date: Wed, 13 Jul 2022 07:10:21 +0000
Message-ID: <151803.c1182849371@nixpkgs.nixlore.dev>
In-Reply-To: <151803@nixpkgs.nixlore.dev>
References: <151803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151803#issuecomment-1182849371
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can still reproduce this issue. It seems to be a cairo bug, fixed by https://github.com/NixOS/nixpkgs/pull/178551. Could you try again after the pr lands in master?
