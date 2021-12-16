From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: wxwidgets: fix build on darwin
Date: Thu, 16 Dec 2021 16:25:39 +0000
Message-ID: <150908.c995974753@nixpkgs.nixlore.dev>
In-Reply-To: <150908@nixpkgs.nixlore.dev>
References: <150908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150908#issuecomment-995974753
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, just to make sure, you really want `wxGTK` running on darwin? or `wxmac` would work for your case too?

@veprbl I think I may have missed this very obvious solution before embarking on this workaround. I'm not actually sure that GTK is necessary for the use cases I'm envisioning. I need to test dependencies accordingly, but to your point this entire PR might actually be redundant.
