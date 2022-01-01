From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: disable glx on darwin by default
Date: Sat, 01 Jan 2022 22:36:19 +0000
Message-ID: <152995.c1003629607@nixpkgs.nixlore.dev>
In-Reply-To: <152995@nixpkgs.nixlore.dev>
References: <152995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152995#issuecomment-1003629607
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we're possibly going to want to enable this on a case-by-case basis why not make it a boolean package argument?

Initially I could not see any package that would use `libepoxy` directly and that also works on darwin. However, I now realized that `gtk3-x11`, `gtk4-x11` would need such a parameter. Perhaps we could add a `libepoxy-x11` attribute for that.
