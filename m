From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: build with openssl 3.0
Date: Wed, 19 Oct 2022 10:39:07 +0000
Message-ID: <196685.c1283795208@nixpkgs.nixlore.dev>
In-Reply-To: <196685@nixpkgs.nixlore.dev>
References: <196685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196685#issuecomment-1283795208
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes openssl 1.1 is still gonna be supported for like a whole year, but keeping a single version of openssl in nixpkgs is an easier choice for maintenance and closure size, and I'm recently tackling them one by one. After all the patch has been circulating between various distributions for a long time, and I'm confident about it's correctness.
