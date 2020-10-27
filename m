From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-beta has broken libxkbcommon dependency
Date: Tue, 27 Oct 2020 21:00:47 +0000
Message-ID: <101782.c717536438@nixpkgs.nixlore.dev>
In-Reply-To: <101782@nixpkgs.nixlore.dev>
References: <101782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101782#issuecomment-717536438
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@terinjokes oh, I missed that this was on 20.03. I backported the fix in 6b5f85a62c445c14ca344bbe0de66927b13e0c20 in case anyone needs it during the one month transition period. Thanks for the report :)
