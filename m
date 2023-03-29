From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce4-panel: 4.18.2 -> 4.19.0
Date: Wed, 29 Mar 2023 20:39:34 +0000
Message-ID: <223616.c1489278032@nixpkgs.nixlore.dev>
In-Reply-To: <223616@nixpkgs.nixlore.dev>
References: <223616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223616#issuecomment-1489278032
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the component is trivially swappable and you do not think having a second copy would cause too much extra maintenance burden, sure go for it.

For GNOME, lot of the components are closely coupled so we would need to package almost everything. And when we had multiple versions packaged simultaneously in the past, it was a mess of the expressions slowly diverging. And `git blame` is still confused by the history suddenly stopping when a new version was added.
