From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coq setupHook searches paths of the form $prefix/lib/coq/$version which is not standard
Date: Mon, 08 Mar 2021 16:46:00 +0000
Message-ID: <113695.c792891188@nixpkgs.nixlore.dev>
In-Reply-To: <113695@nixpkgs.nixlore.dev>
References: <113695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113695#issuecomment-792891188
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley @vbgl @Zimmi48 @roconnor I am tempted to relocate the installation directory
from `lib/coq/${coq-version}/user-contrib` to `lib/coq/user-contrib`.
Please let me know if you see problems in doing so.
