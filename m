From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qalculate-qt pulls in a lot of run-time dependencies
Date: Mon, 26 Jun 2023 04:10:54 +0000
Message-ID: <239487.c1606565022@nixpkgs.nixlore.dev>
In-Reply-To: <239487@nixpkgs.nixlore.dev>
References: <239487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239487#issuecomment-1606565022
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's easier to add a `forQtDoc` flag to qttools, and only use that variant for building the docs.
