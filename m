From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpytop: init at 1.0.0
Date: Tue, 04 Aug 2020 14:44:21 +0000
Message-ID: <94625.c668639306@nixpkgs.nixlore.dev>
In-Reply-To: <94625@nixpkgs.nixlore.dev>
References: <94625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94625#issuecomment-668639306
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Built on darwin, but "Segmentation fault: 11" while "Collecting data and drawing...".

I added `meta.broken = stdenv.isDarwin;` for now.  Unfortunately I don't have any Darwin machine to investigate myself.
